From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:05:24 +0000
Message-ID: <120009.rc617112054@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.8c53f702cc84@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.8c53f702cc84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617112054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typecode/libmagic.nix b/pkgs/development/python-modules/typecode/libmagic.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  preBuild = ''
> +    pushd src/typecode_libmagic
> +
> +    cp ${pkgs.file}/share/misc/magic.mgc data/magic.mgc
> +    cp ${pkgs.file}/lib/libmagic.so lib/libmagic.so
> +    cp ${pkgs.zlib}/lib/libz.so lib/libz-lm539.so.1

```suggestion
    cp ${file}/share/misc/magic.mgc data/magic.mgc
    cp ${file}/lib/libmagic.so lib/libmagic.so
    cp ${zlib}/lib/libz.so lib/libz-lm539.so.1
```

I think we should use ``ln -s`` here.
