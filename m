From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.4.0 -> 5.5.0
Date: Sun, 18 Sep 2022 18:15:15 +0000
Message-ID: <191628.rc973757279@nixpkgs.nixlore.dev>
In-Reply-To: <191628.patch.736ad733a8f6@nixpkgs.nixlore.dev>
References: <191628@nixpkgs.nixlore.dev> <191628.patch.736ad733a8f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191628#discussion_r973757279
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -7,19 +7,21 @@
> [...]
> +    sha256 = "sha256-PqxwWPK5eBcS5d6e0CL4uZHybDye1K8pxniKU99YSAE=";
>    };
>  
>    postPatch = ''
>      patchShebangs ./scripts
>      # ocsp tests require network access
>      sed -i -e '/ocsp\.test/d' -e '/ocsp-stapling\.test/d' scripts/include.am
> +    substituteInPlace scripts/ocsp-stapling2.test \

```suggestion
    # ensure test detects musl-based systems too
    substituteInPlace scripts/ocsp-stapling2.test \
```

Else someone will come along and remove it thinking it makes no difference.
