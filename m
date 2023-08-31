From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Thu, 31 Aug 2023 11:18:23 +0000
Message-ID: <251687.rc1311479878@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1306581274@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1306581274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1311479878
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

Looks like you reviewed the first patch I sent (according to the context in the mail sent by github) where I had this default to true, but after thinking it out it's probably "more in line with upstream" to leave it to false so I had changed it, and it's currently false.

Happy to revert back to true if you think that's OK.
