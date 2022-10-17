From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Mon, 17 Oct 2022 07:24:32 +0000
Message-ID: <133537.rc996694902@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.ef8566f38b42@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.ef8566f38b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r996694902
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cups-drv-rastertosag-gdi/default.nix b/pkgs/misc/cups/drivers/cups-drv-rastertosag-gdi/default.nix
> @@ -35,6 +35,9 @@ python3Packages.buildPythonApplication rec {
>      ln -vst "${placeholder "out"}/lib/cups/filter/" "${placeholder "out"}/bin/rastertosag-gdi"
>      runHook postInstall
>    '';
> +  postFixup = ''
> +    gzip -9nv "${placeholder "out"}/share/cups/model/rastertosag-gdi"/*.ppd

Commenting on your commit message:

> the path to the ppd files in the `model` option needs to be updated.

If I understand correctly, it seems like a breaking change. Perhaps this should be written in `rl-2211.section.md`? Commenting in https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/10 would be a plus.
