From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Meillisearch: module cleanup
Date: Tue, 14 Sep 2021 11:01:41 +0000
Message-ID: <137078.rc708156036@nixpkgs.nixlore.dev>
In-Reply-To: <137078.patch.1edab19b5232@nixpkgs.nixlore.dev>
References: <137078@nixpkgs.nixlore.dev> <137078.patch.1edab19b5232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137078#discussion_r708156036
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -0,0 +1,130 @@
> [...]
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.meilisearch = {
> +      description = "MeiliSearch daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      environment =

Just for the master key "EnvironmentFile="?
