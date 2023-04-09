From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.11] ruby: 2.7.7 -> 2.7.8, 3.0.5 -> 3.0.6, 3.1.3 -> 3.1.4
Date: Sun, 09 Apr 2023 11:05:23 +0000
Message-ID: <224647.rc1161266831@nixpkgs.nixlore.dev>
In-Reply-To: <224647.rc1161102013@nixpkgs.nixlore.dev>
References: <224647@nixpkgs.nixlore.dev> <224647.rc1161102013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224647#discussion_r1161266831
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -90,13 +90,18 @@ let
> [...]
> -            inherit patchSet useRailsExpress ops fetchpatch;
> -            patchLevel = ver.patchLevel;
> -          }).${ver.majMinTiny}
> -          ++ op (lib.versionOlder ver.majMin "3.1") ./do-not-regenerate-revision.h.patch
> -          ++ op (atLeast30 && useBaseRuby) ./do-not-update-gems-baseruby.patch
> +        patches = op (lib.versionOlder ver.majMin "3.1") ./do-not-regenerate-revision.h.patch
> +          ++ op (atLeast30 && useBaseRuby) (
> +            if atLeast32 then ./do-not-update-gems-baseruby-3.2.patch

Thanks, that did the trick.
