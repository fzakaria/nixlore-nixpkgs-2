From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 12:11:43 +0000
Message-ID: <240433.rc1247793748@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1247733469@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1247733469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1247793748
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1,10 +1,34 @@
> [...]
> +#    has announced a release schedule of patch updates, wait until those are in nixpkgs. Otherwise,
> +#    the LLVM updates will have to go through staging instead of being merged into master; and
> +# 2. Fix the resulting breakage. Most things break due to additional warnings being turned into
> +#    errors or additional strictness applied by LLVM. Fixes may come in the form of disabling those
> +#    new warnings or by fixing the actual source (e.g., with a patch or update upstream). If the
> +#    fix is trivial (e.g., adding a missing int to an implicit declaration), it is better to fix
> +#    the problem instead of silencing the warning.
> +

The Linux stdenv starts with a lengthy comment explaining the stdenv’s goals and how to work on it. I’d like to follow that style and precedent. I’d also worry that people working on the stdenv could miss the README (unless they were pointed to it).
