From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.11] ruby: 2.7.7 -> 2.7.8, 3.0.5 -> 3.0.6, 3.1.3 -> 3.1.4
Date: Sat, 08 Apr 2023 11:41:40 +0000
Message-ID: <224647.rc1161102013@nixpkgs.nixlore.dev>
In-Reply-To: <224647.patch.cf2858e46993@nixpkgs.nixlore.dev>
References: <224647@nixpkgs.nixlore.dev> <224647.patch.cf2858e46993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224647#discussion_r1161102013
X-GitHub-Login: LeSuisse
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

This needs to be dropped, `atLeast32` does not exist and we do not need it since we do not have Ruby 3.2 in 22.11.
