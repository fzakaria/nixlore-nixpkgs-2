From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optionalAttrs instead of 'then {}'
Date: Tue, 06 Jun 2023 15:05:49 +0000
Message-ID: <235924.rc1219822837@nixpkgs.nixlore.dev>
In-Reply-To: <235924.rc1217186409@nixpkgs.nixlore.dev>
References: <235924@nixpkgs.nixlore.dev> <235924.rc1217186409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235924#discussion_r1219822837
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/tlc/default.nix b/pkgs/development/coq-modules/tlc/default.nix
> @@ -23,9 +23,7 @@
>      maintainers = [ maintainers.vbgl ];
>    };
>  }).overrideAttrs (x:
> -  if lib.versionAtLeast x.version "20210316"
> -  then {}
> -  else {
> +  lib.optionalAttrs (lib.versionAtLeast x.version "20210316") {

Agreed.
