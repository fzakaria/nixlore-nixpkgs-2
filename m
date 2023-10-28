From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Sat, 28 Oct 2023 00:00:21 +0000
Message-ID: <257780.c1783623218@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#issuecomment-1783623218
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Potential breaking change

`wrapper.nix` is weird. It doesn't work exactly like `python.withPackages`, you can't do:
```
[hubble@Gulo-Laptop:/run/media/hubble/Data/GithubFurry/nixpkgs]$ nix-build -I nixpkgs=./ -E 'with (import <nixpkgs> {}); blender.withPackages(ps: [ps.bpycv])'
error: value is a function while a set was expected

       at «string»:1:29:

            1| with (import <nixpkgs> {}); blender.withPackages(ps: [ps.bpycv])
             |                             ^
```
`blender-with-packages` takes a list of python modules, but it doesn't pass the python packages. Taking a look from the python implmentation for `with-packages.nix`, I rewrote it a bit:
```
[hubble@Gulo-Laptop:/run/media/hubble/Data/GithubFurry/nixpkgs]$ nix-build -I nixpkgs=./ -E 'with (import <nixpkgs> {}); blender.withPackages(ps: [ps.bpycv])'
/nix/store/af8dzhz5b51l7dmwrn3klsldfvpzakwq-blender-wrapped-3.6.5
```
You can still rename the wrapped version -
```
[hubble@Gulo-Laptop:/run/media/hubble/Data/GithubFurry/nixpkgs]$ nix-build -I nixpkgs=./ -E 'with (import <nixpkgs> {}); blender.withPackages(ps: [ps.bpycv]){name = "test";}'
/nix/store/3r8c72cqzpdmfrfv9p8i2agy7ad5dl8n-blender-test-3.6.5
```
This will allow the use for proper versioned `pythonPackages` for the specific blender versions. but it will break backwards compatibility with `blender-with-packages`. **If this is the case, we should aim to merge the PR before the 30th.**

@lucasew @SuperSandro2000 Thoughts?

 Changes proposed: https://github.com/the-furry-hubofeverything/nixpkgs/commit/f3ee9cfdaccda63d063b80c871980153d4f0d3c3
