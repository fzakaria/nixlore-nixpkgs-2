From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Meillisearch: module cleanup
Date: Fri, 10 Sep 2021 12:09:49 +0000
Message-ID: <137078.rc706128821@nixpkgs.nixlore.dev>
In-Reply-To: <137078.rc706098442@nixpkgs.nixlore.dev>
References: <137078@nixpkgs.nixlore.dev> <137078.rc706098442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137078#discussion_r706128821
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -0,0 +1,123 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.meilisearch = {
> +      description = "MeiliSearch daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      environment =
> +        let
> +          masterKey = mkIf (cfg.masterKeyFile != null) (builtins.readFile cfg.masterKeyFile);

I also don't like it.
upstream can't read a secret from a file, I've opened an issue upstream for that.
So until they enable this upstream, I do not know how to do this better unfortunately.
I'm happy to wait if you think that is better.
