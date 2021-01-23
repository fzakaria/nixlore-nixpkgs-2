From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 23:05:10 +0000
Message-ID: <109393.rc563210345@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc563157526@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc563157526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563210345
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -0,0 +1,76 @@
> [...]
> +  options = {
> +    services.bee-clef = {
> +      enable = mkEnableOption "clef external signer instance for Ethereum Swarm Bee";
> +
> +      data-dir = mkOption {
> +        type = types.nullOr types.str;
> +        default = "/var/lib/bee-clef";
> +        description = "Data dir for bee-clef.";

Hmmmmm, [we require it for `meta.description` at least](https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes), but the style in `nixos/` seems to be inconsistent. Maybe we should clarify/decide that for the future.
