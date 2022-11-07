From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NetBox avoid usage of base dir for dynamic content, fix LDAP configuration
Date: Mon, 07 Nov 2022 15:11:01 +0000
Message-ID: <200023.rc1015541746@nixpkgs.nixlore.dev>
In-Reply-To: <200023.patch.5a040c1991ae@nixpkgs.nixlore.dev>
References: <200023@nixpkgs.nixlore.dev> <200023.patch.5a040c1991ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200023#discussion_r1015541746
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -139,6 +142,8 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> +    services.netbox.plugins = mkIf cfg.enableLdap (ps: [ ps.django-auth-ldap ]);

It does not seem it will merge well, alas :/.
Enabling LDAP will prevent anyone from adding any plugin to this list.
I'd advise to write an explicit `merge` function for the option, maybe?
