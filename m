From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Tue, 28 Jun 2022 19:10:23 +0000
Message-ID: <179425.rc908845189@nixpkgs.nixlore.dev>
In-Reply-To: <179425.rc908563163@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.rc908563163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r908845189
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
> @@ -0,0 +1,44 @@
> [...]
> +let cfg = config.services.phylactery;
> +in {
> +  options.services.phylactery = {
> +    enable = mkEnableOption "Whether to enable Phylactery server.";
> +
> +    host = mkOption {
> +      type = types.str;
> +      default = "";

The implementation allows an empty string for host, e.g. :8080 is considered a valid address.  If localhost is better, feel free to tell me to change.
