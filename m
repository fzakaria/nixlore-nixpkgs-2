From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Fri, 02 Sep 2022 13:39:37 +0000
Message-ID: <188949.rc961690940@nixpkgs.nixlore.dev>
In-Reply-To: <188949@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r961690940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk/default.nix b/nixos/modules/services/mail/listmonk/default.nix
> @@ -0,0 +1,181 @@
> [...]
> +            "privacy.domain_blocklist" = mkOption {
> +              type = listOf str;
> +              default = [];
> +              description = lib.mdDoc "E-mail addresses with these domains are disallowed from subscribing.";
> +            };
> +
> +            smtp = mkOption {
> +              type = listOf (submodule (import ./smtp.nix));

Normally we inline this and since this module is quite small I think we should do that here, too.
