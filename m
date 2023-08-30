From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Wed, 30 Aug 2023 09:50:40 +0000
Message-ID: <249243.rc1310006524@nixpkgs.nixlore.dev>
In-Reply-To: <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1310006524
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/declaration-positions.nix b/lib/tests/modules/declaration-positions.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +      # Simulates various patterns of generating modules such as
> +      # programs.firefox.nativeMessagingHosts.ff2mpv. We don't expect to get
> +      # line numbers for these, but we can fall back on knowing the file.
> +      options.generated = discardPositions {
> +        line15 = lib.mkOption {
> +          type = lib.types.int;
> +        };

What if you insert a nested option here? That should work, right?

```suggestion
        };
        nest.nested = lib.mkOption { };
```
