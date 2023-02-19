From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: allow disabling ktls
Date: Sun, 19 Feb 2023 23:56:23 +0000
Message-ID: <216957.rc1111348505@nixpkgs.nixlore.dev>
In-Reply-To: <216957.patch.52a64f715e33@nixpkgs.nixlore.dev>
References: <216957@nixpkgs.nixlore.dev> <216957.patch.52a64f715e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216957#discussion_r1111348505
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -134,7 +135,7 @@ let
>        ++ lib.optional enableSSL3 "enable-ssl3"
>        # We select KTLS here instead of the configure-time detection (which we patch out).
>        # KTLS should work on FreeBSD 13+ as well, so we could enable it if someone tests it.
> -      ++ lib.optional (stdenv.isLinux && lib.versionAtLeast version "3.0.0") "enable-ktls"
> +      ++ lib.optional (enableKTLS && stdenv.isLinux && lib.versionAtLeast version "3.0.0") "enable-ktls"

```suggestion
      ++ lib.optional enableKTLS "enable-ktls"
```
