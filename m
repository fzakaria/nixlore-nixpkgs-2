From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: Fix PKCS11 module library path
Date: Mon, 23 May 2022 21:09:02 +0000
Message-ID: <174055.rc879868211@nixpkgs.nixlore.dev>
In-Reply-To: <174055.rc879233306@nixpkgs.nixlore.dev>
References: <174055@nixpkgs.nixlore.dev> <174055.rc879233306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174055#discussion_r879868211
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdigidocpp/default.nix b/pkgs/development/libraries/libdigidocpp/default.nix
> @@ -10,13 +10,18 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
>      minizip pcsclite opensc openssl xercesc
>      xml-security-c xsd zlib xalanc
>    ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/digidoc-tool \
> +      --prefix LD_LIBRARY_PATH : ${opensc}/lib/pkcs11/

In any case, this should at least include a comment with a link to the upstream PR, so people can track the upstreaming status.

In the case of this application here, all that's needed should be a

```
+  cmakeFlags = [
+    "-DPKCS11_MODULE=${opensc}/lib/opensc-pkcs11.so"
+  ];
```

This currently doesn't work on Linux, as the upstream `FindPKCS11.cmake` unconditionally sets the value - I sent a PR in https://github.com/open-eid/cmake/pull/35 to fix this, which seems a bit cleaner than just setting a random environment variable during the build.
