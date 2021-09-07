From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl3: init at 3.0.0
Date: Tue, 07 Sep 2021 21:50:17 +0000
Message-ID: <137004.rc703874263@nixpkgs.nixlore.dev>
In-Reply-To: <137004.patch.613a0bffcdc5@nixpkgs.nixlore.dev>
References: <137004@nixpkgs.nixlore.dev> <137004.patch.613a0bffcdc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137004#discussion_r703874263
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -205,4 +205,16 @@ in {
> [...]
> +
> +  openssl_3_0 = common {
> +    version = "3.0.0";
> +    sha256 = "sha256-We7fy0bCUhTJvTftYHgpe03wHQEiZ/6enu4x9hvHBTY=";
> +    patches = [
> +      ./3.0/nix-ssl-cert-file.patch
> +      (if stdenv.hostPlatform.isDarwin
> +       then ./1.1/use-etc-ssl-certs-darwin.patch

Shouldn't these patches come from the 3.0 folder or are they the same and the ones in this PR aren't required anymore?
