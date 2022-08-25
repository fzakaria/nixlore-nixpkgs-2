From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glib: fix tests
Date: Thu, 25 Aug 2022 21:06:17 +0000
Message-ID: <188202.rc955423923@nixpkgs.nixlore.dev>
In-Reply-To: <188202.patch.e6973d0bcb64@nixpkgs.nixlore.dev>
References: <188202@nixpkgs.nixlore.dev> <188202.patch.e6973d0bcb64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188202#discussion_r955423923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -154,11 +161,25 @@ stdenv.mkDerivation rec {
>      patchShebangs glib/gen-unicode-tables.pl
>      patchShebangs glib/tests/gen-casefold-txt.py
>      patchShebangs glib/tests/gen-casemap-txt.py

```suggestion
    patchShebangs glib/gen-unicode-tables.pl \
      glib/tests/gen-casefold-txt.py \
      glib/tests/gen-casemap-txt.py
```
Unrelated but we can simplify this
