From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Tue, 11 Apr 2023 07:04:56 +0000
Message-ID: <225274.rc1162383625@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161957057@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161957057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1162383625
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,401 @@
> [...]
> +        description = lib.mdDoc ''
> +          Whether to enable PufferPanel web interface.
> +        '';
> +      };
> +
> +      registrationEnabled = lib.mkOption {
> +        type = lib.types.nullOr lib.types.bool;
> +        default = null;

Improved docs for this option.

```
This option overrides corresponding setting set via web interface
after service restart. If set to `null` (default), PufferPanel default
configuration is used (registration is enabled but can be disabled in
settings). If set to a boolean value, registration can be temporarily
toggled (until restart) in settings.
```
