From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 11 Oct 2020 07:42:59 +0000
Message-ID: <100066.rc502879282@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502879282
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -28,7 +31,13 @@
> [...]
> -assert ngspiceSupport -> libngspice != null;
> +assert withNgspice -> libngspice != null;
> +assert stdenv.lib.assertMsg (!ngspiceSupport)
> +  "nspiceSupport is deprecated. Use withNgspice instead.";
> +assert stdenv.lib.assertMsg (!oceSupport)
> +  "oceSupport is deprecated. Use withOCE instead.";
> +assert stdenv.lib.assertMsg (!scriptingSupport)
> +  "scriptingSupport is deprecated. Use withScripting instead.";

Excellent.
