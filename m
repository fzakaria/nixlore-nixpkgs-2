From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: fix opening orca screen reader settings from kde systemsettings and kcmshell5 in kcm_access kcm
Date: Wed, 05 Apr 2023 12:24:40 +0000
Message-ID: <219498.rc1158447076@nixpkgs.nixlore.dev>
In-Reply-To: <219498.patch.3c7b83c71e24@nixpkgs.nixlore.dev>
References: <219498@nixpkgs.nixlore.dev> <219498.patch.3c7b83c71e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219498#discussion_r1158447076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -115,10 +118,20 @@ mkDerivation {
> [...]
> +      # run gsettings with desktop schemas for using in kcm_accces kcm
> +      gsettings-wrapper = writeShellScript "gsettings-wrapper" ''
> +        export XDG_DATA_DIRS=$XDG_DATA_DIRS:${gsettings-desktop-schemas.out}/share/gsettings-schemas/${gsettings-desktop-schemas.name}
> +        exec ${glib}/bin/gsettings "$@"
> +      '';
> +    in
> +    [
> +      ''-DNIXPKGS_HWCLOCK=\"${lib.getBin util-linux}/sbin/hwclock\"''

This is under sbin, but does it really require the suid bit? If so this needs to be the wrapper path because the store file does not have that.
