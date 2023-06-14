From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Wed, 14 Jun 2023 02:01:48 +0000
Message-ID: <236295.rc1228885763@nixpkgs.nixlore.dev>
In-Reply-To: <236295.rc1227903824@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.rc1227903824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1228885763
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -71,6 +85,10 @@ in
>  
>    config =
>      lib.mkIf cfg.enable {
> +      warnings = lib.optional (cfg.settings.federation.enabled) ''

Okay I think [this recent force-push](https://github.com/NixOS/nixpkgs/compare/a8058c7b4c7bc445e1c8b1c23e470d565dacd640..a3527512d7a9fbad6a20aab6eacfcae101028757) should hide it. Kinda hacks, not sure if that's the intended way to do this.
