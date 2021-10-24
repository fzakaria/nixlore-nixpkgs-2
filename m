From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Sun, 24 Oct 2021 11:45:57 +0000
Message-ID: <141240.rc735106355@nixpkgs.nixlore.dev>
In-Reply-To: <141240.rc734348654@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev> <141240.rc734348654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#discussion_r735106355
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
> @@ -102,7 +109,7 @@ in {
>            # objectClass is case-insensitive, so don't need to capitalize ${database}
>            objectClass = [ "olcdatabaseconfig" "olc${database}config" ];
>            olcDatabase = "{1}${database}";
> -          olcDbDirectory = lib.mkDefault "/var/db/openldap";
> +          olcDbDirectory = lib.mkDefault "/var/lib/openldap/slapd.d";

also this option has been deprecated, maybe we should remove it altogether now?
