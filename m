From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asterisk: add sub-package with ldap support
Date: Fri, 21 Apr 2023 19:58:21 +0000
Message-ID: <220892.rc1174120394@nixpkgs.nixlore.dev>
In-Reply-To: <220892.rc1174091180@nixpkgs.nixlore.dev>
References: <220892@nixpkgs.nixlore.dev> <220892.rc1174091180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220892#discussion_r1174120394
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24550,6 +24550,8 @@ with pkgs;
>  
>    asterisk-module-sccp = callPackage ../servers/asterisk/sccp { };
>  
> +  asterisk-ldap = lowPrio (asterisk.override { ldapSupport = true; });

because if there is no prio set and there is more then one bin with the same name from different packages. It will link the one with the higher prio, if you ripgrep through nixpkgs it seems like setting lowPrio for overrides is commen practice.
