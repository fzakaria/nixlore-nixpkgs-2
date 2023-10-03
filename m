From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Tue, 03 Oct 2023 20:52:39 +0000
Message-ID: <230380.rc1344726020@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1320608347@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1320608347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1344726020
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

Can you explain more? If I don't set a default for `mockDriver`, the user will have to explicitly specify it as `false` even if they don't care about the mock driver (which almost no user will care about). With the current implementation, they only need to specify it if they need it.

I guess I'm not seeing what downside of the current implementation you're trying to overcome?
