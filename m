From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 0.7.1 -> 0.9.0
Date: Tue, 03 Jan 2023 05:57:34 +0000
Message-ID: <202559.c1369419033@nixpkgs.nixlore.dev>
In-Reply-To: <202559@nixpkgs.nixlore.dev>
References: <202559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202559#issuecomment-1369419033
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but in the future, it would be better to use our recommended approach (task build-release). @AlekSi 

Better in what ways?

I tried to do just that (use tasks for building) and the primary problem that I ran into was with the [gen-version task](https://github.com/FerretDB/FerretDB/blob/main/build/version/generate.go). Specifically, there is no git repo to run git commands against when `fetchFromGithub` is used as it typically only fetches archives, so that leaves that task (and thus the build) dead in the water. 

I tried using `fetchGit` with the `deepClone` argument set to `true` (which also implies the `leaveDotGit` argument) in hopes that it would be a (suboptimal *) workaround, but `git describe --dirty` failed. Probably because a shallow clone was done despite the `deepClone` argument (see https://github.com/NixOS/nixpkgs/issues/179788). 

>  \* suboptimal because it seems that leaving the `.git` directory leads to [reproducibility issues](https://github.com/NixOS/nixpkgs/issues/8567).

Strike two, then. I'm not sure how get the task working without a workaround for `fetchGit` and `deepClone` (which I'm not hopeful for since it seems like a seldom-used and not well-liked argument). 

It seems then that the task route, while ensuring that packages are built consistently regardless of distro seems to be a bit of a (Nix-specific) quagmire.

As for what the best way forward is, I'm afraid I must defer to others with more Nix packaging experience.

edit: I don't see what's wrong with manually writing the `build/version/*.txt` files as is already (partially) done. 

In case anyone is interested in reproducing my build attempt using the package's built-in [tasks](https://github.com/FerretDB/FerretDB/blob/main/Taskfile.yml):

```nix
{ lib, buildGoModule, fetchgit, go-task, git }:

buildGoModule rec {
  pname = "ferretdb";
  version = "0.8.0";

  src = fetchgit {
    url = "https://github.com/FerretDB/FerretDB";
    rev = "v${version}";
    sha256 = "sha256-BiTVTFep7xF1OhMh/I0RzK/mDJLunaU6vfuq33Yga3I=";
    deepClone = true;
  };

  vendorSha256 = "sha256-VWDRwf3pnD+Q516d05kfm0iPUuSHs00QKGYN4rqNfw4=";

  nativeBuildInputs = [ go-task git ]; # Trying to build the task bin using `go generate tools/tools.go` did not work at all due to the way dependencies are handled/vendored.

  # override the standard buildPhase of buildGoModule
  buildPhase = ''
  task build-release
  '';

  # meta = ...
}
```
building that results in...
```
[...snip...]
building
task: [gen-version] go generate -x ./build/version
go run ./generate.go
fatal: No names found, cannot describe anything.
branch.txt: fetchgit
commit.txt: c3230915b4462373b6591ec56aa8b13eb04215a3
panic: Failed to run "git describe --dirty": exit status 128

goroutine 18 [running]:
main.runGit({0xc0000527a8?, 0x0?, 0x0?})
        ./generate.go:37 +0x11b
main.main.func1()
        ./generate.go:59 +0x9b
created by main.main
        ./generate.go:56 +0x85
exit status 2
build/version/version.go:58: running "go": exit status 1
```
