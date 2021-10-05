From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: fix eval after #136909
Date: Tue, 05 Oct 2021 10:29:11 +0000
Message-ID: <140594.rc722105379@nixpkgs.nixlore.dev>
In-Reply-To: <140594.rc722104694@nixpkgs.nixlore.dev>
References: <140594@nixpkgs.nixlore.dev> <140594.rc722104694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140594#discussion_r722105379
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -349,7 +349,7 @@ in
>        server = mkMerge [
>          {
>            DOMAIN = cfg.domain;
> -          STATIC_ROOT_PATH = cfg.staticRootPath;
> +          STATIC_ROOT_PATH = toString cfg.staticRootPath;

Not sure which behavior is better.
