From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] gamescope: init at 3.11.33-jupiter-3.3-2
Date: Fri, 12 Aug 2022 22:39:16 +0000
Message-ID: <186347.rc944913821@nixpkgs.nixlore.dev>
In-Reply-To: <186347.patch.fa005d50ae08@nixpkgs.nixlore.dev>
References: <186347@nixpkgs.nixlore.dev> <186347.patch.fa005d50ae08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186347#discussion_r944913821
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, libxkbcommon
> +, libcap
> +, SDL2
> +, pipewire
> +, udev
> +, pixman
> +, libinput
> +, libseat

```
error: Function called without required argument "libseat" at /home/jon/.cache/nixpkgs-review/pr-186347-1/nixpkgs/pkgs/applications/window-managers/gamescope/default.nix:18, did you mean "libXext", "libjcat" or "libnet"?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/ydf4ra1q1bi9v2xkwdslxj44m9b77km3-nixpkgs-review-2.6.4/lib/python3.9/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /run/user/1000/tmps5f6z53z; }) failed to run, /run/user/1000/tmps5f6z53z was stored inspection
https://github.com/NixOS/nixpkgs/pull/186347 failed to build
```
We shouldn't be using aliased package names
