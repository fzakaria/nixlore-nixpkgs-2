From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Fri, 16 Dec 2022 01:46:56 +0000
Message-ID: <192285.rc1050296707@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1049102836@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1049102836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1050296707
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
> @@ -0,0 +1,1029 @@
> [...]
> +                  type = types.nonEmptyStr;
> +                  description = mdDoc "Instance description.";
> +                };
> +
> +                static_dir = mkOption {
> +                  type = absolutePath;
> +                  visible = false;
> +                  default = "${cfg.stateDir}/static";

Ah, so you want to provide either an option of the directory being totally static, or user-managed?

I'm not entirely sure what you're proposing, but you seem to be having the same constraints in mind that I'd have, so I'll just wait and see the next version.

Adding a derivation for an emoji pack would be very useful, because it would allow us to see how one is supposed to be used and have a working example for users.
