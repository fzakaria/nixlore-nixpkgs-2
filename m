From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Tue, 20 Sep 2022 09:32:40 +0000
Message-ID: <191718.rc975114601@nixpkgs.nixlore.dev>
In-Reply-To: <191718.patch.667f1e1022de@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.patch.667f1e1022de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r975114601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -55,12 +63,33 @@ rec {
> [...]
>        inherit name extraPkgs;
> -      src = extract { inherit name src; };
> +      src = extracted;
> +
> +      extraInstallCommands = args.extraInstallCommands or ''
> +        # Dont include the version number in the binary name
> +        if [ -f "$out/bin/${name}" ]; then
> +          mv "$out/bin/${name}" "$out/bin/${lib.getName name}"

name is just here for compatibility reasons because pname + version support is not that old yet. I would prefer to remove it, too and only rely on pname + version
