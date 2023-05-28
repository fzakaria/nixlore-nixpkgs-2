From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: dynamic user + defaults
Date: Sun, 28 May 2023 09:52:26 +0000
Message-ID: <234498.rc1208477653@nixpkgs.nixlore.dev>
In-Reply-To: <234498.rc1208230266@nixpkgs.nixlore.dev>
References: <234498@nixpkgs.nixlore.dev> <234498.rc1208230266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234498#discussion_r1208477653
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -88,17 +79,8 @@ in
> [...]
> -      };
> -
> -      users.users = optionalAttrs (cfg.user == "ntfy-sh") {
> -        ntfy-sh = {
> -          isSystemUser = true;
> -          group = cfg.group;
> +          # Upstream Requirements
> +          LimitNOFILE = 20500;

Didn't see that there was an example with value 20500 in the docs :) If changing this value has no downside effects for people running a small instance I'm fine with it :)
