From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: update config to match new schema, update package and fix update script
Date: Wed, 08 Nov 2023 15:45:32 +0000
Message-ID: <247828.rc1386835141@nixpkgs.nixlore.dev>
In-Reply-To: <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
References: <247828@nixpkgs.nixlore.dev> <247828.patch.c60dd90d1f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247828#discussion_r1386835141
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/adguardhome.nix b/nixos/tests/adguardhome.nix
> @@ -104,32 +98,37 @@
> [...]
>  
>      with subtest("Default config test"):
> -        emptyConf.wait_for_unit("adguardhome.service")
> -        emptyConf.wait_for_open_port(3000)
> +      emptyConf.wait_for_unit("adguardhome.service")
> +      emptyConf.wait_for_open_port(3000)
> +
> +    with subtest("Minimal schema_version 23 (settings = null) config test"):

```suggestion
    with subtest("Minimal schema_version 23 config test"):
```

As `settings` is not explicitly set to `null` (and that's also not the default).
