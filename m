From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: .pc files should not contain /usr paths
Date: Sat, 22 Apr 2023 14:55:20 +0000
Message-ID: <224119.c1518679143@nixpkgs.nixlore.dev>
In-Reply-To: <224119@nixpkgs.nixlore.dev>
References: <224119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224119#issuecomment-1518679143
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `mkdir -p $out/lib/pkg-config` ... `mv $out/pkg-config/* $out/lib/pkg-config`

Or just
```
mkdir $out/lib
mv $out/pkg-config $out/lib/
```
> What does this mean actually? Are you refering to a specific nixpkgs version

So, by "nixpkgs" I refer to any check out of the nixpkgs git repo. When you write `import /path/to/nixpkgs/` what Nix does is it reads and evaluates `/path/to/nixpkgs/default.nix`. An example of that is `import <nixpkgs>`, where `<nixpkgs>` is being expanded depending on how your system is configured. E.g. I get:
```
❯ nix eval --impure --expr "<nixpkgs>"
/etc/nixpkgs/channels/nixpkgs
❯ ls /etc/nixpkgs/channels/nixpkgs -l
lrwxrwxrwx 1 root root 50 Mar 17 02:29 /etc/nixpkgs/channels/nixpkgs -> /nix/store/rmw0kq593g38kj9dwpg5ka81bbskh9dm-source
❯ ls /etc/nixpkgs/channels/nixpkgs
CONTRIBUTING.md  COPYING  default.nix  doc  flake.nix  lib  maintainers  nixos  pkgs  README.md
```
Your path will likely be different, but the structure will be the same and it'll match that of https://github.com/NixOS/nixpkgs/

> and leaving me with a placeholder { ... } or can one put {} too which will by default load the available one

Now, after `import <nixpkgs>` comes the `import <nixpkgs> { }`.
If you look at `<nixpkgs>/default.nix`, you'll find that it is actually a function.
It accepts arguments such as `config`, `overlays`, `system`.
For example, you can call nixpkgs as `import <nixpkgs> { config = { allowUnfree = true; } }` and then you'll get an instance of nixpkgs where unfree errors are disabled.

> `with import ./. { ... };`

A required argument of `import <nixpkgs>` is `system`, which is a string that looks like `"x86_64-linux"`.
However, when you use `nix-shell` this argument is allowed to default `builtins.currentSystem` which evaluates "impurely" into the current system's platform. We call this "impure" because it depends on environment: on one machine you'll get `x86_64-linux`, and on another you'll get `aarch64-darwin`.

As a result, you can just use `with import ./. { }` to get an instance of the nixpkgs package set.
The result of `import ./. { }` (or `import <nixpkgs> { }`) is a dictionary that contains attributes like `lib`, and `cudaPackages`, and `bash`, etc.

>  I wonder if nix shell is out of the question with these packages since it is a newer experimental command?

We use both in practice
