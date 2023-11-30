From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] net-cpp: init at 3.1.0
Date: Thu, 30 Nov 2023 17:40:30 +0000
Message-ID: <260869.rc1411055825@nixpkgs.nixlore.dev>
In-Reply-To: <260869.patch.fd304c145964@nixpkgs.nixlore.dev>
References: <260869@nixpkgs.nixlore.dev> <260869.patch.fd304c145964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260869#discussion_r1411055825
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/net-cpp/package.nix b/pkgs/by-name/ne/net-cpp/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    # Be more lenient with how quickly HTTP test server must be up, for slower hardware / archs
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/ubports-team/net-cpp/-/raw/941d9eceaa66a06eabb1eb79554548b47d4a60ab/debian/patches/1007_wait-for-flask.patch";
> +      hash = "sha256-nsGkZBuqahsg70PLUxn5EluDjmfZ0/wSnOYimfAI4ag=";
> +    })
> +  ];
> +
> +  postPatch = lib.optionalString finalAttrs.doCheck ''

```suggestion
  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
```

This covers the case where `doCheck = false;` is set using an override. I remembed the cross people discussing it on matrix.
