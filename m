From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: optionally support reloading on config changes
Date: Wed, 27 Oct 2021 22:08:08 +0000
Message-ID: <143147.rc737881556@nixpkgs.nixlore.dev>
In-Reply-To: <143147.rc737827750@nixpkgs.nixlore.dev>
References: <143147@nixpkgs.nixlore.dev> <143147.rc737827750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143147#discussion_r737881556
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -466,3 +466,9 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
>  
>  - The `cawbird` Twitter client now uses its own API keys to count as different application than upstream builds. This is done to evade application-level rate limiting. While existing accounts continue to work, users may want to remove and re-register their account in the client to enjoy a better user experience and benefit from this change.
> +
> +- The new option `services.prometheus.enableReload` has been introduced which, when enabled, causes the prometheus systemd service to reload when its config file changes instead of restarting which is the default.
> +
> +  More specifically the following property holds: switching to a configuration (`switch-to-configuration`) that changes the prometheus configuration only finishes successully when prometheus has finished loading the new configuration.
> +
> +  `enableReload` is `false` by default in which case the old semantics of restarting the prometheus systemd service are in effect.

> Also please update the xml file according to the readme.

We have both a markdown as well as an XML file? I'll look for it and update it tomorrow. Thanks for the heads-up!
