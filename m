From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.16 -> 4.4.27
Date: Mon, 06 Jul 2020 15:14:25 +0000
Message-ID: <92252.rc450292412@nixpkgs.nixlore.dev>
In-Reply-To: <92252.patch.40e7f275639e@nixpkgs.nixlore.dev>
References: <92252@nixpkgs.nixlore.dev> <92252.patch.40e7f275639e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92252#discussion_r450292412
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/eid-mw/default.nix b/pkgs/tools/security/eid-mw/default.nix
> @@ -8,29 +8,24 @@
> [...]
>    buildInputs = [ gtk3 pcsclite libxml2 libproxy curl openssl ];
>    preConfigure = ''
>      mkdir openssl
>      ln -s ${openssl.out}/lib openssl
>      ln -s ${openssl.bin}/bin openssl
>      ln -s ${openssl.dev}/include openssl
>      export SSL_PREFIX=$(realpath openssl)
> +    sed -i "s%c_rehash%openssl rehash%g" plugins_tools/eid-viewer/Makefile.in

For simple substitutions that do not rely on regular expressions, `substituteInPlace` is more canonical:

```suggestion
    substituteInPlace plugins_tools/eid-viewer/Makefile.in \
      --replace "c_rehash" "openssl rehash"
```
