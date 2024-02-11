From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transfer-sh: init at 1.6.0
Date: Sun, 11 Feb 2024 15:41:32 +0000
Message-ID: <239916.rc1485617324@nixpkgs.nixlore.dev>
In-Reply-To: <239916.rc1242211923@nixpkgs.nixlore.dev>
References: <239916@nixpkgs.nixlore.dev> <239916.rc1242211923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239916#discussion_r1485617324
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,422 @@
> [...]
> +
> +      LISTENER = mkOption {
> +        description = "port to use for http";
> +        default = 6080;
> +        type = types.nullOr types.int;
> +      };
> +
> +      PROFILE_LISTENER = mkOption {

This is irrelevant. 

No one here calls an attribute `--enable-simd-specific-optimizations` just "for keeping it as is so the docs are consistent" with Autoconf-like scripts, or `-DENABLE_SIMD_SPECIFIC_OPTIMIZATIONS` just "for keeping it as is so the docs are consistent" with CMake scripts.
Just look at any `package.nix | default.nix` elsewhere.

On the other hand, the usage you are doing around the code is a repeating sequence of things  like

```nix
PROFILE_LISTENER = toString cfg.PROFILE_LISTENER;
```

and no one will die if you use

```nix
PROFILE_LISTENER = toString cfg.profileListener;
```
