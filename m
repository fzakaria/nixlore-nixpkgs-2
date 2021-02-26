From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merkaartor: adopt package
Date: Fri, 26 Feb 2021 18:29:58 +0000
Message-ID: <114401.rc583836151@nixpkgs.nixlore.dev>
In-Reply-To: <114401.patch.9362479cde18@nixpkgs.nixlore.dev>
References: <114401@nixpkgs.nixlore.dev> <114401.patch.9362479cde18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114401#discussion_r583836151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/merkaartor/default.nix b/pkgs/applications/misc/merkaartor/default.nix
> @@ -12,25 +27,46 @@ mkDerivation rec {
> [...]
> -      sha256 = "NAisplnS3xHSlRpX+fH15NpbaD+uM57OCsTYGKlIR7U=";
> -    })
> -  ];
> +  patches = [(fetchpatch {
> +    # Fix build with Qt 5.15 (missing QPainterPath include)
> +    url = "https://github.com/openstreetmap/merkaartor/commit/e72553a7ea2c7ba0634cc3afcd27a9f7cfef089c.patch";
> +    sha256 = "NAisplnS3xHSlRpX+fH15NpbaD+uM57OCsTYGKlIR7U=";
> +  })] ++ lib.optional withGpsdlib (fetchpatch {

```suggestion
  patches = [
    # Fix build with Qt 5.15 (missing QPainterPath include)
    (fetchpatch {
      url = "https://github.com/openstreetmap/merkaartor/commit/e72553a7ea2c7ba0634cc3afcd27a9f7cfef089c.patch";
      sha256 = "NAisplnS3xHSlRpX+fH15NpbaD+uM57OCsTYGKlIR7U=";
    })
  ] ++ lib.optionals withGpsdlib [
    (fetchpatch {
```
