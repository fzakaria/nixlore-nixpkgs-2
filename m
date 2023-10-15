From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ayatana-indicators: init messaging indicator, module, test
Date: Sun, 15 Oct 2023 10:32:37 +0000
Message-ID: <243476.rc1359850463@nixpkgs.nixlore.dev>
In-Reply-To: <243476.rc1359754453@nixpkgs.nixlore.dev>
References: <243476@nixpkgs.nixlore.dev> <243476.rc1359754453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243476#discussion_r1359850463
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ayatana-indicators/default.nix b/pkgs/applications/misc/ayatana-indicators/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +      inherit (self) callPackage;
> +    in
> +    {
> +      ayatana-indicator-messages = callPackage ./ayatana-indicator-messages {
> +        inherit (lomiri) cmake-extras;
> +      };
> +    }
> +  )

Originally my idea was to have different package scopes for "vanilla" and "lomiri-enhancements" indicators, and there was a bad package test along with them in here. But Lomiri scope would need Lomiri enhancements in `libayatana-common`, which needs unmerged stuff. And if Lomiri stuff for non-Lomiri is the way I'll go with this, then this will be wholly obsolete & `passthru.ayatana-indicators` will be good enough for making them stand out.

Will rethink & retest along with the rest. This extra scope will prolly be dropped though, yeah.
