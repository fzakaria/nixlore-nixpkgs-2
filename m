From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _9base: init at unstable-2019-09-11
Date: Thu, 28 Sep 2023 12:13:50 +0000
Message-ID: <214932.rc1340038393@nixpkgs.nixlore.dev>
In-Reply-To: <214932.rc1191504269@nixpkgs.nixlore.dev>
References: <214932@nixpkgs.nixlore.dev> <214932.rc1191504269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214932#discussion_r1340038393
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/9base/default.nix b/pkgs/tools/system/9base/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  preBuild = ''
> +    substituteInPlace config.mk \
> +      --replace "@PREFIX@" "${placeholder "out"}" \
> +      --replace "@LDFLAGS@" "${if enableStatic then "-static" else ""}" \
> +      --replace "@CC@" "${stdenv.cc.targetPrefix}cc" \
> +      --replace "@AR@" "${stdenv.cc.targetPrefix}ar"
> +  '' +
> +  lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''

I think this suggestion is missing a `!`, added with that amendment
