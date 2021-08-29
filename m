From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Sun, 29 Aug 2021 14:37:45 +0000
Message-ID: <136095.c907802513@nixpkgs.nixlore.dev>
In-Reply-To: <136095@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#issuecomment-907802513
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A less-manual derivation for this package, seems to launch fine on my end.

```nix
{ stdenv
, lib
, fetchFromGitHub
, fetchpatch
, meson
, pkg-config
, ninja
, lua5_2
, pcre2
, SDL2
, freetype
, agg
}:

let
  reproc-meson = fetchFromGitHub {
    owner = "franko";
    repo = "reproc";
    # Revision from subprojects/reproc.wrap
    rev = "v14.2.3-meson-1";
    sha256 = "14b66nh8ddprp0krzbzgcmjxwkg7z7jh9ma4nq1pnvjdgik8gkgi";
  };
in
stdenv.mkDerivation rec {
  pname = "lite-xl";
  version = "2.0.1";

  src = fetchFromGitHub {
    owner = "lite-xl";
    repo = "lite-xl";
    rev = "v${version}";
    sha256 = "1an5hima94ldirj6p42vwwr8c94c9if0m3kspxhvgr7zl57yc5pr";
  };

  patches = [
    # Fixes compatibility with Lua5.2, remove patch when PR merged
    # https://github.com/lite-xl/lite-xl/pull/435
    (fetchpatch {
      name = "0001-replace-unpack-with-table.unpack.patch";
      url = "https://github.com/lite-xl/lite-xl/pull/435.patch";
      sha256 = "1168qzcm6f5lkizsbzflmca371279z5yqmgdnrcypp43ij6bf1r0";
    })
  ];

  nativeBuildInputs = [ meson pkg-config ninja ];

  buildInputs = [ lua5_2 pcre2 SDL2 freetype agg ];

  postPatch = ''
    ln -s ${reproc-meson} subprojects/reproc
  '';
}
```

![Bildschirmfoto von 2021-08-29 16-32-59](https://user-images.githubusercontent.com/23431373/131254061-f001a48a-aae3-4249-919e-60539f75a810.png)
