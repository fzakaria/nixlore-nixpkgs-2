From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/sssd-ldap: init
Date: Thu, 03 Sep 2020 04:01:41 +0000
Message-ID: <96885.rc482689653@nixpkgs.nixlore.dev>
In-Reply-To: <96885.patch.64ce52713ce1@nixpkgs.nixlore.dev>
References: <96885@nixpkgs.nixlore.dev> <96885.patch.64ce52713ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96885#discussion_r482689653
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sssd-ldap.nix b/nixos/tests/sssd-ldap.nix
> @@ -0,0 +1,93 @@
> [...]
> +          networking.firewall.allowedTCPPorts = [ 389 ];
> +
> +          services.openldap = {
> +            enable = true;
> +            rootdn = "cn=${ldapRootUser},${dbSuffix}";
> +            rootpw = ldapRootPassword;
> +            suffix = dbSuffix;
> +            declarativeContents = ''

We might need to migrate this once https://github.com/NixOS/nixpkgs/pull/94610 by @kwohlfahrt is merged.
