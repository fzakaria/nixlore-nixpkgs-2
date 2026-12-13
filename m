From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencolorio: fix i686 build
Date: Sun, 13 Dec 2026 01:26:10 +0000
Message-ID: <536904.rc4901659348@nixpkgs.nixlore.dev>
In-Reply-To: <536904.patch.60d2b77df53a@nixpkgs.nixlore.dev>
References: <536904@nixpkgs.nixlore.dev> <536904.patch.60d2b77df53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536904#discussion_r4901659348
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencolorio/package.nix b/pkgs/by-name/op/opencolorio/package.nix
> @@ -23,13 +23,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "AcademySoftwareFoundation";
>      repo = "OpenColorIO";
>      rev = "v${version}";
> -    hash = "sha256-b4tdQ9VH9M7hAD5Uuxu4QKwwpaVwroj/Bvg+Zsy0M1M=";
> +    hash = "sha256-iI32dnGZdizLBOs7IQtmLUYMPWxadvWNeqZjy49AWb0=";
>    };

I'd include this fix in a separate commit here

```suggestion
  src = fetchFromGitHub {
    owner = "AcademySoftwareFoundation";
    repo = "OpenColorIO";
    rev = "v${version}";
    hash = "sha256-iI32dnGZdizLBOs7IQtmLUYMPWxadvWNeqZjy49AWb0=";
  };
  
  # Fix floating-point conversion on 32-bit platforms
  patches = lib.optionals stdenv.hostPlatform.is32bit [
    (fetchpatch2 {
      url = "https://github.com/jbeder/yaml-cpp/commit/ebb85dd462f1d5842f4a059225553ded71c5c5e2.patch?full_index=1";
      hash = "sha256-R59bACHzQZrCTFWiRJtdKY+p2Hu/l2mtpGzNeiOtvZM=";
    })
  ];
```
