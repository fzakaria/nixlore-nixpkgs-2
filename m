From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: init at 3.3.0
Date: Tue, 13 Apr 2021 16:54:24 +0000
Message-ID: <110634.rc612620400@nixpkgs.nixlore.dev>
In-Reply-To: <110634.rc607277758@nixpkgs.nixlore.dev>
References: <110634@nixpkgs.nixlore.dev> <110634.rc607277758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110634#discussion_r612620400
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -13,6 +13,21 @@ let
>          export NG_CLI_ANALYTICS=false
>        '';
>      };
> +
> +    aws-azure-login = super.aws-azure-login.override (
> +      if stdenv.isDarwin
> +      then {}
> +      else {

Thanks. I will open a separate PR to fix the other instances in this file then too.
