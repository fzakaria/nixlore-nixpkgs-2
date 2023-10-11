From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: mergeable log configuration
Date: Wed, 11 Oct 2023 12:30:53 +0000
Message-ID: <260008.rc1354890690@nixpkgs.nixlore.dev>
In-Reply-To: <260008.rc1350719840@nixpkgs.nixlore.dev>
References: <260008@nixpkgs.nixlore.dev> <260008.rc1350719840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260008#discussion_r1354890690
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -1008,6 +1042,8 @@ in {
>      # default them, so they are additive
>      services.matrix-synapse.extras = defaultExtras;
>  
> +    services.matrix-synapse.log = defaultCommonLogConfig;

I think making this recursively default makes it a lot harder for people who want to override the log config in its entirety as every property would need to be unset/overridden. I'm not sure though whether there's actually a useful use case for this, so unless we find any I'm fine with the proposed change to `mkDefault`.
