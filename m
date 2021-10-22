From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/openldap: refactor the openldap module to make it safer and more versatile
Date: Fri, 22 Oct 2021 08:41:33 +0000
Message-ID: <141240.rc734348654@nixpkgs.nixlore.dev>
In-Reply-To: <141240.patch.bcac8b045cac@nixpkgs.nixlore.dev>
References: <141240@nixpkgs.nixlore.dev> <141240.patch.bcac8b045cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141240#discussion_r734348654
X-GitHub-Login: Mic92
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

I would use `stateVersion` here to keep the old default for old nixos installations.
