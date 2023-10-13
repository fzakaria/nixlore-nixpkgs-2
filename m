From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: mergeable log configuration
Date: Fri, 13 Oct 2023 14:55:09 +0000
Message-ID: <260008.rc1358375741@nixpkgs.nixlore.dev>
In-Reply-To: <260008.rc1350719840@nixpkgs.nixlore.dev>
References: <260008@nixpkgs.nixlore.dev> <260008.rc1350719840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260008#discussion_r1358375741
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -1008,6 +1042,8 @@ in {
>      # default them, so they are additive
>      services.matrix-synapse.extras = defaultExtras;
>  
> +    services.matrix-synapse.log = defaultCommonLogConfig;

> I think making this recursively default makes it a lot harder for people who want to override the log config in its entirety as every property would need to be unset/overridden

This should be doable with `services.matrix-synapse.log = mkForce ...;`.

The sole difference of what @SuperSandro2000 suggested should be whether you need to override e.g. `services.matrix-synapse.log.root.level` with `mkForce` (currently the case with my patch) or not (doable when recursively doing `mkDefault`).

However, revisiting this again: I was concerned about corner cases (where it's more correct to `mkDefault` an attribute-set rather than its attribtues inside), but we know the default, i.e. the configuration where `mapAttrsRecursive` gets applied upon and that one seems fine, so I'm inclined to just do that.
