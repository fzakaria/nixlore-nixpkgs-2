From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] nixos/manual: remove md-to-db.sh
Date: Wed, 08 Feb 2023 15:46:01 +0000
Message-ID: <215324.rc1100331755@nixpkgs.nixlore.dev>
In-Reply-To: <215324.patch.d041641b1abc@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev> <215324.patch.d041641b1abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324#discussion_r1100331755
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -68,7 +68,30 @@ let
>        optionIdPrefix = "test-opt-";
>      };
>  
> -  sources = lib.sourceFilesBySuffices ./. [".xml"];
> +  sources = runCommand "manual-sources" {

Shouldn't this go in `generatedSources`?
