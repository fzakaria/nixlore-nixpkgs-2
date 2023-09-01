From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 01 Sep 2023 11:01:57 +0000
Message-ID: <251687.rc1312888481@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1306581274@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1306581274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1312888481
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -0,0 +1,447 @@
> [...]
> +            type = types.bool;
> +            default = true;
> +            description = mdDoc "Whether to log to stdout (will go to systemd service). Level can be changed with logLevel.";
> +          };
> +          blockDailyCheck = mkOption {
> +            type = types.bool;
> +            default = true;
> +            description = mdDoc "Disable telemetry. This has priority over the 'Server telemetry' setting in admin panel.";

hmm, let's forget my complicated and probably incorrect English and try again:
 - Cryptpad's default has telemetry enabled (this isn't present in the config by default)
 - I'm torn between "respect upstream choice" and "I don't like telemetry to be opt-out"

The first version of this patch had this set to true (= telemetry disabled), but thinking it through I gave it and made it as upstream. Having the setting here in the config will hopefully make it easy enough to notice for anyone who cares.

On a side note, I just checked the code and I think I was wrong; the way the setting works in the admin menu, and that has priority alright. This setting is only effective until the admin menu has been clicked (that's a bit hard to fomulate... For example setting this to true (=disabled) will disable telemetry at start, but the menu will be showing telemetry enabled. Clicking to disable telemetry in the menu will check the box but not change anything; clicking again will re-enable telemetry)
I'll reformulate the comment to say this is the initial value until changed in the admin menu instead.
