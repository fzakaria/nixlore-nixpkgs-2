From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Sun, 09 Apr 2023 06:23:00 +0000
Message-ID: <225274.rc1161223847@nixpkgs.nixlore.dev>
In-Reply-To: <225274.rc1161173406@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.rc1161173406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1161223847
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,621 @@
> [...]
> +    else
> +      null;
> +
> +  mkOptionNullable = { type, default ? null, ... }@args:
> +    lib.mkOption (args // {
> +      type = lib.types.nullOr type;
> +      inherit default;
> +    });

I’ve removed options that use `toJSONOrNull` and `mkOptionNullable`, leaving us with `ipwrap` (named after similar Ansible function), `joinHostPort` (named after `net.JoinHostPort` in Go) and `bootToStringOrNull`. Of those, `ipwrap` and `joinHostPort` are good candidates for `lib`.
