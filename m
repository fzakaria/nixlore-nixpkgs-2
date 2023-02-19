From: "weiren2" <weiren2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: fix broken links to public assets
Date: Sun, 19 Feb 2023 12:00:15 +0000
Message-ID: <217025.c1435969199@nixpkgs.nixlore.dev>
In-Reply-To: <217025@nixpkgs.nixlore.dev>
References: <217025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217025#issuecomment-1435969199
X-GitHub-Login: weiren2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we change:
> 
> https://github.com/NixOS/nixpkgs/blob/042598f1989709751cab749a94dffdba9e926593/nixos/modules/services/web-apps/outline.nix#L784
> 
> To `${cfg.package}/share/outline`
> 
> Move everything in `build` up a level and revert [06a70ad](https://github.com/NixOS/nixpkgs/commit/06a70adfa9c6f303306a595bb675465e40080311).

Also this suggested fix didn't work unfortunately (without patching the upstream code). The `public` directory is assumed to be [three level up](https://github.com/outline/outline/blob/21ce145f67b26cd7c4493258c65b5d1731b23a79/server/routes/index.ts#L32) from `$build/server/routes`. So to move contents of `build` up one level, we still need to somehow link/duplicate `public` one level up or patch the upstream code.

That's why I decided to use symlink and try to keep the changes minimal.

### Alternative 
Following this idea (changing the working dir), another possible fix is to stick to the setup of [upstream docker](https://github.com/outline/outline/blob/21ce145f67b26cd7c4493258c65b5d1731b23a79/Dockerfile) as close as possible. In short:

 - We copy the relevant directory and files. In `nixpkgs/pkgs/servers/web-apps/outline/default.nix`:
```
# installPhase:
...
    mkdir -p $out/bin $out/share/outline
    mv build public node_modules server package.json $out/share/outline/
...
```
- and then change the working directory in `nixpkgs/nixos/modules/services/web-apps/outline.nix`
```
# serviceConfig:
...
 WorkingDirectory = "${cfg.package}/share/outline"; 
...
```
I haven't tried this fix yet. Let me know if we want to implement in this way.
