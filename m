From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: refactor assertions for missing listener resources
Date: Wed, 20 Sep 2023 12:10:25 +0000
Message-ID: <256289.rc1331534702@nixpkgs.nixlore.dev>
In-Reply-To: <256289.rc1331462851@nixpkgs.nixlore.dev>
References: <256289@nixpkgs.nixlore.dev> <256289.rc1331462851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256289#discussion_r1331534702
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -937,6 +936,13 @@ in {
>  
>    config = mkIf cfg.enable {
>      assertions = [
> +      {
> +        assertion = lib.any (listenerSupportsResource "client") cfg.settings.listeners;

Looking for a client listener in either `cfg.settings.listeners` or `cfg.workers.*.worker_listeners` should be enough as we already have the assertion for a replication listener (and now with this PR for `cfg.settings.instance_map.main` as well).
