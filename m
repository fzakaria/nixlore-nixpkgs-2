From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openssl_1_1: use less
Date: Thu, 20 Oct 2022 11:32:22 +0000
Message-ID: <196906.rc1000507329@nixpkgs.nixlore.dev>
In-Reply-To: <196906.patch.332770b9547a@nixpkgs.nixlore.dev>
References: <196906@nixpkgs.nixlore.dev> <196906.patch.332770b9547a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196906#discussion_r1000507329
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cyrus-sasl/default.nix b/pkgs/development/libraries/cyrus-sasl/default.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
>    patches = [
>      # Fix cross-compilation
>      ./cyrus-sasl-ac-try-run-fix.patch
> +    # make compatible with openssl3. can probably be dropped with any release after 2.1.28
> +    ./openssl3.patch

I think we should be able to fetchpatch here.
