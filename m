From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Fri, 08 Jul 2022 11:55:38 +0000
Message-ID: <180598.rc916746091@nixpkgs.nixlore.dev>
In-Reply-To: <180598.patch.85f088766267@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.patch.85f088766267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r916746091
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +let
> +  cfg = config.services.alps;
> +in {
> +  options.services.alps = {
> +    enable = mkEnableOption "alps";
> +
> +    port = mkOption {

This too can be simplified as a single option `listenAddress`, which allows for neat shorthand like `:8080`.
