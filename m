From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Thu, 26 Oct 2023 22:48:28 +0000
Message-ID: <230380.rc1373897828@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1320608347@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1320608347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1373897828
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
> @@ -0,0 +1,158 @@
> [...]
> +      '';
> +    };
> +
> +    mockDriver = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = mdDoc ''
> +        Use a mock USB serial driver (mutually exclusive with serialPort option).

I think the unfortunate interface design choice is that `serialPort` may be `null`, which will trigger the assertion instead of the standard error, that a required option is not set.

Ideally the mock driver wouldn't be a user-facing option in the first place, and could be configured in the test using `extraFlags`. That option is also something a regular user could benefit from.
