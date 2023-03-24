From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody module: add mod_pubsub
Date: Fri, 24 Mar 2023 17:03:40 +0000
Message-ID: <222916.rc1147852084@nixpkgs.nixlore.dev>
In-Reply-To: <222916.patch.7d5fbbcf0ae4@nixpkgs.nixlore.dev>
References: <222916@nixpkgs.nixlore.dev> <222916.patch.7d5fbbcf0ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222916#discussion_r1147852084
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -390,6 +390,54 @@ let
> [...]
> +        description = lib.mdDoc "Whether to automatically create non-existent nodes when someone subscribes";
> +      };
> +      autocreateOnPublish = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc "Whether to automatically create non-existent nodes when someone publishes";
> +      };
> +      maxItems = mkOption {

This is called `pubsub_max_items` in the config, but that seems so redundant as `cfg.pubsub.pubsubMaxItems`.
