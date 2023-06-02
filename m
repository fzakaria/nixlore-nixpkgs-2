From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: requires postgres
Date: Fri, 02 Jun 2023 01:52:52 +0000
Message-ID: <235364.rc1213837970@nixpkgs.nixlore.dev>
In-Reply-To: <235364.rc1213644969@nixpkgs.nixlore.dev>
References: <235364@nixpkgs.nixlore.dev> <235364.rc1213644969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235364#discussion_r1213837970
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -65,6 +65,7 @@ in
>  
>      systemd.services.atuin = {
>        description = "atuin server";
> +      requires = [ "postgresql.service" ];
>        after = [ "network.target" "postgresql.service" ];

I've made a small change towards that. It doesn't implement full database configuration, but it does add createLocally. I'm looking to implement the minimal change that fixes the crash on server restart. Hopefully that is enough.
