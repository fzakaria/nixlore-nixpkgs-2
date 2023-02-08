From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Shiori: fix test
Date: Wed, 08 Feb 2023 14:38:20 +0000
Message-ID: <180034.rc1100228105@nixpkgs.nixlore.dev>
In-Reply-To: <180034@nixpkgs.nixlore.dev>
References: <180034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180034#discussion_r1100228105
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
> @@ -40,6 +40,7 @@ in {
>        environment.SHIORI_DIR = "/var/lib/shiori";
>  
>        serviceConfig = {
> +        ExecStartPre = "${package}/bin/shiori migrate";

Reverted in 1.5.4 and also master is on 1.5.4 already via https://github.com/NixOS/nixpkgs/pull/213332.

https://github.com/go-shiori/shiori/releases/tag/v1.5.4
