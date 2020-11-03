From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Tue, 03 Nov 2020 23:08:04 +0000
Message-ID: <99968.rc517008273@nixpkgs.nixlore.dev>
In-Reply-To: <99968.patch.060d02570254@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev> <99968.patch.060d02570254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#discussion_r517008273
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -1,7 +1,7 @@
>  { stdenv, lib, makeDesktopItem
>  , unzip, libsecret, libXScrnSaver, wrapGAppsHook
>  , gtk2, atomEnv, at-spi2-atk, autoPatchelfHook
> -, systemd, fontconfig, libdbusmenu
> +, systemd, fontconfig, libdbusmenu, buildFHSUserEnvBubblewrap

Nit: `buildFHSUserEnvBubblewrap` is only meant as a temporary measure until it replaces `buildFHSUserEnv` completely, so vscode should probably not explicitly depend on it and rather override the `buildFHSUserEnv` with it in its callPackage.
