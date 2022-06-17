From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nixos/,}clickshare-csc1: remove (qt4)
Date: Fri, 17 Jun 2022 19:34:49 +0000
Message-ID: <177913.rc900455134@nixpkgs.nixlore.dev>
In-Reply-To: <177913.patch.bd86db18330c@nixpkgs.nixlore.dev>
References: <177913@nixpkgs.nixlore.dev> <177913.patch.bd86db18330c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177913#discussion_r900455134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -47,6 +47,13 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
>  - The `isPowerPC` predicate, found on `platform` attrsets (`hostPlatform`, `buildPlatform`, `targetPlatform`, etc) has been removed in order to reduce confusion.  The predicate was was defined such that it matches only the 32-bit big-endian members of the POWER/PowerPC family, despite having a name which would imply a broader set of systems.  If you were using this predicate, you can replace `foo.isPowerPC` with `(with foo; isPower && is32bit && isBigEndian)`.
>  
> +- The Barco ClickShare driver/client package `pkgs.clickshare-csc1` and its NixOS
> +  configuration option `programs.clickshare-csc1.enable` have been removed,
> +  as it requires `qt4`, which reached its end-of-life 2015 and
> +  will no longer be supported by nixpkgs.
> +  [According to Barco](https://www.barco.com/de/support/knowledge-base/4380-can-i-use-linux-os-with-clickshare-base-units)
> +  many of their base unit models can be used with Google Chrome and the Google Cast extension.

```suggestion
- The Barco ClickShare driver/client package `pkgs.clickshare-csc1` and the option `programs.clickshare-csc1.enable` have been removed,
  as it requires `qt4`, which reached its end-of-life 2015 and will no longer be supported by nixpkgs.
  [According to Barco](https://www.barco.com/de/support/knowledge-base/4380-can-i-use-linux-os-with-clickshare-base-units) many of their base unit models can be used with Google Chrome and the Google Cast extension.
```
