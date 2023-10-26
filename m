From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 01:49:13 +0000
Message-ID: <258558.rc1372481880@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1372481880
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,138 @@
> [...]
> +  cfg = config.services.c2FmZQ-server;
> +
> +  argsFormat = with lib; {
> +    type = with types; let
> +      valueType = nullOr (oneOf [
> +        bool int str
> +      ]) // {
> +        description = "c2FmZQ-server params";

I'd recommend against overriding this description. It's a lot more useful to know that this is a `nullOr (oneOf [ bool int str ])`, rather than having to go through the documentation upstream to figure out what values it supports.
