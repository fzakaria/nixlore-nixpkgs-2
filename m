From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl3: init at 3.0.0
Date: Tue, 07 Sep 2021 23:26:02 +0000
Message-ID: <137004.rc703917002@nixpkgs.nixlore.dev>
In-Reply-To: <137004.patch.613a0bffcdc5@nixpkgs.nixlore.dev>
References: <137004@nixpkgs.nixlore.dev> <137004.patch.613a0bffcdc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137004#discussion_r703917002
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -198,11 +198,29 @@ in {
> [...]
> +    version = "3.0.0";
> +    sha256 = "sha256-We7fy0bCUhTJvTftYHgpe03wHQEiZ/6enu4x9hvHBTY=";
> +    patches = [
> +      ./3.0/nix-ssl-cert-file.patch
> +
> +      # openssl will only compile in KTLS if the current kernel supports it.
> +      # This patch disables build-time detection.
> +      ./3.0/openssl-disable-kernel-detection.patch

openssl builds will only enable KTLS if the builder has kernel-headers available, and if CONFIG_KTLS is enabled there. I believe this breaks the isolation and separation of concerns.

Disabling detection and building ktls none-the-less will throw runtime error when user will want to do KTLS-related operation, and should fallback to the usual implementation.
