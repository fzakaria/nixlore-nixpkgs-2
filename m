From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Sun, 27 Nov 2022 14:16:41 +0000
Message-ID: <200788.rc1032939567@nixpkgs.nixlore.dev>
In-Reply-To: <200788.rc1020674860@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev> <200788.rc1020674860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#discussion_r1032939567
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    protoc-gen-go-grpc
> +  ];
> +
> +  preBuild = ''
> +    make compile-protos
> +  '';
> +
> +  doCheck = false;

lets fix that test

"From fixture location"

the test fails, because /build/source is no git repo
```nix
{
  preCheck = ''
    (
      set -x
      cd /build/source
      git rev-parse --show-cdup || rc=$?
      echo rc = $rc
    )
  '';
```
```
fatal: not a git repository (or any of the parent directories): .git
rc = 128
```
fixed by adding
```nix
{
  preCheck = ''
    # TestDeleteRepoRoot, TestShutdown: mkdir $HOME
    HOME=/tmp

    # Test_getTraversePath requires that source is a git repo
    # pwd: /build/source/cli
    pushd ..
    git config --global init.defaultBranch main
    git init
    popd
  '';
```
see https://github.com/dlip/nixpkgs/pull/1

https://github.com/vercel/turbo/blob/0fe2584912a8908907a7216a8628871d396f3e4f/cli/internal/hashing/package_deps_hash_test.go#L194
```go
func Test_getTraversePath(t *testing.T) {
	fixturePath := getFixture(1)

	tests := []struct {
		name     string
		rootPath turbopath.AbsoluteSystemPath
		want     turbopath.RelativeUnixPath
		wantErr  bool
	}{
		{
			name:     "From fixture location",
			rootPath: fixturePath,
			want:     turbopath.RelativeUnixPath("../../../"),
			wantErr:  false,
		},
		{
			name:     "Traverse out of git repo",
			rootPath: fixturePath.UntypedJoin("..", "..", "..", ".."),
			want:     "",
			wantErr:  true,
		},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			got, err := getTraversePath(tt.rootPath)
			if (err != nil) != tt.wantErr {
				t.Errorf("getTraversePath() error = %v, wantErr %v", err, tt.wantErr)
				return
			}
			if !reflect.DeepEqual(got, tt.want) {
				t.Errorf("getTraversePath() = %v, want %v", got, tt.want)
			}
		})
	}
}
```
```
    package_deps_hash_test.go:210: getTraversePath() error = exit status 128, wantErr false
--- FAIL: Test_getTraversePath (0.01s)
    --- FAIL: Test_getTraversePath/From_fixture_location (0.01s)
    --- PASS: Test_getTraversePath/Traverse_out_of_git_repo (0.00s)
FAIL
FAIL    github.com/vercel/turbo/cli/internal/hashing    0.242s
FAIL
```
```go
// getTraversePath gets the distance of the current working directory to the repository root.
// This is used to convert repo-relative paths to cwd-relative paths.
//
// `git rev-parse --show-cdup` always returns Unix paths, even on Windows.
func getTraversePath(rootPath turbopath.AbsoluteSystemPath) (turbopath.RelativeUnixPath, error) {
        cmd := exec.Command("git", "rev-parse", "--show-cdup")
        cmd.Dir = rootPath.ToString()

        traversePath, err := cmd.Output()
        if err != nil {
                return "", err
        }

        trimmedTraversePath := strings.TrimSuffix(string(traversePath), "\n")

        return turbopath.RelativeUnixPathFromUpstream(trimmedTraversePath), nil
}
```
git error 128 ...

maybe a trailing newline in fixturePath

maybe related to the sourceRoot issue
with `src + "cli"` the repo root is hidden from the builder

caching the build phase
```nix
# https://github.com/NixOS/nixpkgs/pull/200788

{ lib, stdenv, go, fetchFromGitHub, buildGoModule, git, nodejs, protobuf, protoc-gen-go, protoc-gen-go-grpc }:

let build =

buildGoModule rec {
  pname = "turbo";
  version = "1.6.3";

  src = fetchFromGitHub {
    owner = "vercel";
    repo = "turbo";
    rev = "v${version}";
    sha256 = "csapIeVB0FrLnmtUmLrRe8y54xmK50X30CV476DXEZI=";
  };

  sourceRoot = "source/cli";
  #modRoot = "source/cli";

  vendorSha256 = "Kx/CLFv23h2TmGe8Jwu+S3QcONfqeHk2fCW1na75c0s=";
  nativeBuildInputs = [
    git
    nodejs
    protobuf
    protoc-gen-go
    protoc-gen-go-grpc
  ];

  preBuild = ''
    make compile-protos
  '';

  postInstall = ''
    mkdir $out/build
    cp -r /build/source $out/build
  '';

  # One test failing due to nix build environment: Test_getTraversePath/From_fixture_location
  doCheck = false;

  meta = with lib; {
    description = "Turborepo is a high-performance build system for JavaScript and TypeScript codebases";
    homepage = "https://turbo.build/";
    maintainers = with maintainers; [ dlip ];
    license = licenses.mpl20;
  };
}

; in

(build.overrideAttrs (old: {
  src = build;
  sourceRoot = "turbo-1.6.3/build/source/cli";
  # source files from nix store are read only
  preConfigure = ''
    chmod -R +w /build
  '';
  # configurePhase will create vendor from original sources
  postConfigure = ''
    patch -p2 < ${./debug-test.patch}
    # run only package_deps_hash_test.go
    find . -name '*_test.go' -not -name package_deps_hash_test.go -delete
  '';

  vendorHash = null;

    # based on /home/user/src/nixpkgs/pkgs/build-support/go/module.nix
    buildPhase = ''
      runHook preBuild

      exclude='\(/_\|examples\|Godeps\|testdata'
      if [[ -n "$excludedPackages" ]]; then
        IFS=' ' read -r -a excludedArr <<<$excludedPackages
        printf -v excludedAlternates '%s\\|' "''${excludedArr[@]}"
        excludedAlternates=''${excludedAlternates%\\|} # drop final \| added by printf
        exclude+='\|'"$excludedAlternates"
      fi
      exclude+='\)'

      buildGoDir() {
        local cmd="$1" dir="$2"

        . $TMPDIR/buildFlagsArray

        declare -a flags
        flags+=($buildFlags "''${buildFlagsArray[@]}")
        flags+=(''${ldflags:+-ldflags="$ldflags"})
        flags+=("-v" "-p" "$NIX_BUILD_CORES")

        if [ "$cmd" = "test" ]; then
          flags+=(-vet=off)
          flags+=($checkFlags)
        fi

        local OUT
        if ! OUT="$(go $cmd "''${flags[@]}" $dir 2>&1)"; then
          if ! echo "$OUT" | grep -qE '(no( buildable| non-test)?|build constraints exclude all) Go (source )?files'; then
            echo "$OUT" >&2
            return 1
          fi
        fi
        if [ -n "$OUT" ]; then
          echo "$OUT" >&2
        fi
        return 0
      }

      getGoDirs() {
        local type;
        type="$1"
        if [ -n "$subPackages" ]; then
          echo "$subPackages" | sed "s,\(^\| \),\1./,g"
        else
          find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique | grep -v "$exclude"
        fi
      }

      if (( "''${NIX_DEBUG:-0}" >= 1 )); then
        buildFlagsArray+=(-x)
      fi

      if [ ''${#buildFlagsArray[@]} -ne 0 ]; then
        declare -p buildFlagsArray > $TMPDIR/buildFlagsArray
      else
        touch $TMPDIR/buildFlagsArray
      fi
      if [ -z "$enableParallelBuilding" ]; then
          export NIX_BUILD_CORES=1
      fi

      # dont build
      #for pkg in $(getGoDirs ""); do
      #  echo "Building subPackage $pkg"
      #  buildGoDir install "$pkg"
      #done

    '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
      # normalize cross-compiled builds w.r.t. native builds
      (
        dir=$GOPATH/bin/${go.GOOS}_${go.GOARCH}
        if [[ -n "$(shopt -s nullglob; echo $dir/*)" ]]; then
          mv $dir/* $dir/..
        fi
        if [[ -d $dir ]]; then
          rmdir $dir
        fi
      )
    '' + ''
      runHook postBuild
    '';

  doCheck = true;
  postInstall = "";
}))
```
