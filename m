From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: allow disabling ktls
Date: Sun, 19 Feb 2023 23:56:03 +0000
Message-ID: <216957.rc1111348445@nixpkgs.nixlore.dev>
In-Reply-To: <216957.patch.52a64f715e33@nixpkgs.nixlore.dev>
References: <216957@nixpkgs.nixlore.dev> <216957.patch.52a64f715e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216957#discussion_r1111348445
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -3,6 +3,7 @@
>  , withZlib ? false, zlib
>  , enableSSL2 ? false
>  , enableSSL3 ? false
> +, enableKTLS ? true

```suggestion
, enableKTLS ? stdenv.isLinux && lib.versionAtLeast version "3.0.0"
```
