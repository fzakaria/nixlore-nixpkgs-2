From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: fix eval after #136909
Date: Tue, 05 Oct 2021 10:30:29 +0000
Message-ID: <140594.rc722106350@nixpkgs.nixlore.dev>
In-Reply-To: <140594.rc722104694@nixpkgs.nixlore.dev>
References: <140594@nixpkgs.nixlore.dev> <140594.rc722104694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140594#discussion_r722106350
X-GitHub-Login: yu-re-ka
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

For the example (`pkgs.gitea`) it doesn't make a difference.
For users, they should be able to decide if they want to add a path to the store or not.
