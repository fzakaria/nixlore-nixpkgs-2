From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Tue, 13 Jun 2023 10:31:51 +0000
Message-ID: <236295.rc1227903824@nixpkgs.nixlore.dev>
In-Reply-To: <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1227903824
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -71,6 +85,10 @@ in
>  
>    config =
>      lib.mkIf cfg.enable {
> +      warnings = lib.optional (cfg.settings.federation.enabled) ''

Accessing the option works, because it still exists. Ideally, we could remove the option entirely and use `attryByPath` for this check. If that doesn't work, the option should be made hidden.
