From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Mon, 18 Sep 2023 14:18:45 +0000
Message-ID: <230380.rc1328804018@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1320608347@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1320608347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1328804018
X-GitHub-Login: graham33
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

I think this would be poor UX: if the user sets only the required options, they'd get something they almost certainly don't want (the mock driver is only useful for testing). This way they are prompted to specify what they probably want (the serial port), or to choose the mock driver explicitly.
