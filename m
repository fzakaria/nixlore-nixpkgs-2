From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 11 Jul 2021 02:09:21 +0000
Message-ID: <129506.c877729641@nixpkgs.nixlore.dev>
In-Reply-To: <129506@nixpkgs.nixlore.dev>
References: <129506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129506#issuecomment-877729641
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada:
> Is there a simple way to test any potential fix?

You could test via a small property test for parts of the implementation:

Nix expression (disclaimer: **really** ugly copypasta)
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  original = mkScript ''
    local varSlice="$var[*]"
    case "''${!varSlice-}" in
      *" $pkg "*) return 0;;
    esac
    unset -v varSlice
  '';

  newVersion = mkScript ''
    if [[ "''${var}[*]" = *" $pkg "* ]]; then
      return 0
    fi
  '';

  mkScript = snippet: pkgs.writeScript "find-inputs.sh" ''
    #!${pkgs.stdenv.shell}
    set -e
    set -o pipefail

    declare -a pkgsBuildBuild pkgsBuildHost pkgsBuildTarget
    declare -a pkgsHostHost pkgsHostTarget
    declare -a pkgsTargetTarget

    declare -a pkgBuildAccumVars=(pkgsBuildBuild pkgsBuildHost pkgsBuildTarget)
    declare -a pkgHostAccumVars=(pkgsHostHost pkgsHostTarget)
    declare -a pkgTargetAccumVars=(pkgsTargetTarget)

    declare -a pkgAccumVarVars=(pkgBuildAccumVars \
      pkgHostAccumVars pkgTargetAccumVars)

    findInputs() {
      local -r pkg="$1"
      local -ri hostOffset="$2"
      local -ri targetOffset="$3"

      # Sanity check
      (( "$hostOffset" <= "$targetOffset" )) || exit -1

      local varVar="''${pkgAccumVarVars[$hostOffset + 1]}"
      local varRef="$varVar[\$targetOffset - \$hostOffset]"
      local var="''${!varRef}"
      unset -v varVar varRef

      ${snippet}

      eval "$var"'+=("$pkg")'
    }

    someOtherVar=abc
    shift
    while [ $# -ge 3 ]; do
      set -x
      findInputs "$1" "$2" "$3"
      set +x
      shift 3
    done

    declare -p pkgsHostHost pkgsHostTarget
    declare -p pkgsTargetTarget

    declare -p pkgBuildAccumVars
    declare -p pkgHostAccumVars
    declare -p pkgTargetAccumVars

    declare -p pkgAccumVarVars
  '';

  testScript = pkgs.writeText "test.py" ''
    from string import ascii_letters
    from subprocess import run
    from hypothesis import given, settings
    import hypothesis.strategies as st

    @given(st.lists(st.tuples(
      st.one_of(
        st.text(alphabet=ascii_letters, min_size=1),
        *map(st.just, [
          'someOtherVar', 'pkgAccumVarVars', 'pkgBuildAccumVars',
          'pkgHostAccumVars', 'pkgTargetAccumVars', 'pkgsBuildBuild',
          'pkgsBuildHost', 'pkgsBuildTarget', 'pkgsHostHost',
          'pkgsHostTarget', 'pkgsTargetTarget',
        ]),
      ),
      st.integers(-1, 1),
      st.integers(-1, 1)
    ), min_size=1))
    @settings(max_examples=1000)
    def test_find_inputs(data):
      args = []
      for word, hoff, toff in data:
        args += [word, str(hoff), str(toff)]
      oldout = run(["${original}", '--'] + args, capture_output=True)
      newout = run(["${newVersion}", '--'] + args, capture_output=True)
      if oldout.stdout == newout.stdout and \
         oldout.returncode == newout.returncode:
        return

      msg = '\n' \
        f'\nOld stdout:\n{oldout.stdout.decode()}' \
        f'\nNew output:\n{newout.stdout.decode()}' \
        '\n' \
        f'\nOld stderr:\n{oldout.stderr.decode()}' \
        f'\nNew stderr:\n{newout.stderr.decode()}'
      raise AssertionError(msg)

    test_find_inputs()
  '';

in pkgs.runCommand "test" {
  inherit testScript;
  nativeBuildInputs = [ pkgs.python3 pkgs.python3Packages.hypothesis ];
} "python3 \"$testScript\" && touch \"$out\""
```
A less isolated way would be to test it via @vcunat's method above: https://github.com/NixOS/nixpkgs/commit/01a6015c39cdf939cea5df46f16ae2b2bc5979a3, eg. by using a separate `git worktree` and pointing `setupScript` to the file of the worktree you're currently working on and then continuously building `wineWowPackages.full`.
