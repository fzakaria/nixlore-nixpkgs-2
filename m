From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sun, 14 May 2023 12:24:31 +0000
Message-ID: <230380.rc1193137569@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1193136245@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1193136245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1193137569
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js.nix b/nixos/modules/services/home-automation/zwave-js.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +    mockDriver = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = mdDoc ''
> +        Use a mock USB serial driver (mutually exclusive with serialPort option).
> +      '';
> +    };

Definitely debatable, I went with this approach since it seemed a bit weird to require a serialPort in the case the mock driver is being used, and pass it on the command line even though we don't want it to be used.
