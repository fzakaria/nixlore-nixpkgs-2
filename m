From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: 1.0.30 -> 1.0.32
Date: Sat, 20 Mar 2021 21:48:09 +0000
Message-ID: <113707.rc598163954@nixpkgs.nixlore.dev>
In-Reply-To: <113707.patch.c20cd1834f67@nixpkgs.nixlore.dev>
References: <113707@nixpkgs.nixlore.dev> <113707.patch.c20cd1834f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113707#discussion_r598163954
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -1,10 +1,101 @@
> [...]
> +
> +# For backwards compatibility with older setups; use extraFirmware instead:
> +, gt68xxFirmware ? null, snapscanFirmware ? null
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "sane-backends";
> +  version = "1.0.32";

Nit: maybe add a comment here warning people that contrarily to most packages just bumping this isn't enough to bump the source URL?
