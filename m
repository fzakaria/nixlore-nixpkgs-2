From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Thu, 01 Apr 2021 12:57:01 +0000
Message-ID: <118192.rc605636115@nixpkgs.nixlore.dev>
In-Reply-To: <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev> <118192.patch.f063bceb82e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#discussion_r605636115
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +      startAt = mkOption {
> +        type = with types; either str (listOf str);
> +        description = "When to run moodle-dl. See systemd.time(7) for the format.";
> +      };
> +
> +      directory = mkOption {
> +        default = "/var/lib/moodle";

Seems like this will [conflict with our `moodle` module](https://github.com/NixOS/nixpkgs/blob/9cea2bf89b5cbe90d933b2a0b3018692342657b4/nixos/modules/services/web-apps/moodle.nix#L12). Not saying that is definitely a problem... but you should either change it or add an `assertion` that `services.moodle.enable` is not set to `true` if this module is enabled. Or change the user this runs as, etc...
