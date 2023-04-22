From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: .pc files should not contain /usr paths
Date: Sat, 22 Apr 2023 13:34:39 +0000
Message-ID: <224119.c1518662070@nixpkgs.nixlore.dev>
In-Reply-To: <224119@nixpkgs.nixlore.dev>
References: <224119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224119#issuecomment-1518662070
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope it is OK I am writing all the steps which are obvious for you and thank you for the patience and guidance. As you can tell I am a beginner so I know if you see some weird steps that I am making you will let me know

I begin like this:
```bash
cd nixpkgs
```
Create and switch to a new branch for changes:
```bash
git checkout -b fix-cuda-pkg-config
```
> `nix edit nixpkgs#cudaPackages.cuda_cudart` opens `build-cuda-redist-package.nix` in your editor:

Great tip!
```nix
nix edit nixpkgs#cudaPackages.cuda_cudart
```
Now the fix for the missing `pkg-config --list-all` output is:

> Ah, I guess we need to move `$out/pkg-config` to `$out/lib/pkg-config` for `pkg-config` setup hooks to pick these up automatically. E.g. once you enter `mkShell { packages = [ pkg-config ]; buildInputs = [ zlib ]; }`, `PKG_CONFIG_PATH` should already be extended with a path to `zlib.pc`'s directory

> You can do this with `mv` and in the same `installPhase`

Here's the breakdown as I understand:

1. Create a new directory for `pkg-config`: `mkdir -p $out/lib/pkg-config`. I guess this doesn't exist so we have to create it. Aha, the `lib` directory should already exist so with `-p` flag in `mkdir -p` we make sure it creates the directory path if any part of it is missing.

2. Move the contents of `pkg-config` to the new directory: `mv $out/pkg-config/* $out/lib/pkg-config`.

3. Update the path in the sed command to patch the `.pc` files: `$out/lib/pkg-config/*.pc`.
```nix
# Patch the .pc files to replace /usr/local/cuda-XX.Y with $out
    sed -i 's|^cudaroot=.*$|cudaroot=${placeholder "out"}|' $out/lib/pkg-config/*.pc
```
> A way to think about this is that Bash is the effect system for the purely-functional Nix. Of course, we do prefer declarative solutions

Mhmm this makes sense. Does this also mean, and I'm just thinking out loud, that since `bash` is the actual effect system (I'm not aware how huge is this) that there are numerous opportunities for declarative programs to be built on top on Nix that would functionally encapsulate the effects? In a way Nix is a very *fertile* ground. OK

> You'll have to import the particular nixpkgs revision you're working on, e.g. you can enter its directory and import ./. { ... }

What does this mean actually? Are you refering to a specific `nixpkgs` version and leaving me with a placeholder `{ ... }` or can one put `{}` too which will by default load the available one? Am I supposed to make a `shell.nix` environment where this specific `<nixpkgs>` will be declared and then work from that? I understand that it is probably importing the available `nixpkgs` in my cloned directory. Something like:
```nix
with import ./. { ... };

mkShell {
  packages = [ pkg-config ];
  buildInputs = [ zlib ];
}
```
I do have some reading to do to better understand all this and the difference between pure and impure `nix-shell`, so thank you also for being patient with me. I wonder if `nix shell` is out of the question with these packages since it is a newer experimental command?

OK, this is all super interesting, and i am doing it in spare time so I will keep digging at this. Regarding the second issue you referenced I investigated it a bit and will work on it tonight after which I will write about it too.
