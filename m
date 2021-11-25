From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init http3 libraries
Date: Thu, 25 Nov 2021 13:35:23 +0000
Message-ID: <147359.rc756895571@nixpkgs.nixlore.dev>
In-Reply-To: <147359.patch.4aa1a4d8a220@nixpkgs.nixlore.dev>
References: <147359@nixpkgs.nixlore.dev> <147359.patch.4aa1a4d8a220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147359#discussion_r756895571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quictls/default.nix b/pkgs/development/libraries/quictls/default.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +assert (
> +  lib.assertMsg (!withPerl -> stdenv.hostPlatform != stdenv.buildPlatform)
> +  "withPerl should not be disabled unless cross compiling"
> +);
> +
> +with lib;
> +

Doing with over the entire file is discouraged.
