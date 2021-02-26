From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merkaartor: adopt package
Date: Fri, 26 Feb 2021 18:30:09 +0000
Message-ID: <114401.rc583836281@nixpkgs.nixlore.dev>
In-Reply-To: <114401.patch.9362479cde18@nixpkgs.nixlore.dev>
References: <114401@nixpkgs.nixlore.dev> <114401.patch.9362479cde18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114401#discussion_r583836281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/merkaartor/default.nix b/pkgs/applications/misc/merkaartor/default.nix
> @@ -12,25 +27,46 @@ mkDerivation rec {
> [...]
> +    # Fix build with Qt 5.15 (missing QPainterPath include)
> +    url = "https://github.com/openstreetmap/merkaartor/commit/e72553a7ea2c7ba0634cc3afcd27a9f7cfef089c.patch";
> +    sha256 = "NAisplnS3xHSlRpX+fH15NpbaD+uM57OCsTYGKlIR7U=";
> +  })] ++ lib.optional withGpsdlib (fetchpatch {
> +    # Added a condition to use the new timespec_t on gpsd APIs >= 9
> +    url = "https://github.com/openstreetmap/merkaartor/commit/13b358fa7899bb34e277b32a4c0d92833050f2c6.patch";
> +    sha256 = "129fpjm7illz7ngx3shps5ivrxwf14apw55842xhskwwb0rf5szb";
> +  });

```suggestion
    })
  ];
```
