From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Sun, 29 Aug 2021 14:55:03 +0000
Message-ID: <136095.c907805479@nixpkgs.nixlore.dev>
In-Reply-To: <136095@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#issuecomment-907805479
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work fine too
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
, reproc
}:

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
    # Lets meson fallback to the system reproc if available.
    # remove patch when 2.0.2 is proposed.
    (fetchpatch {
      name = "0001-use-dependency-fallbacks-use-system-reproc-if-available.patch";
      url = "https://github.com/lite-xl/lite-xl/commit/973acb787aacb0164b2f4ae6fe335d250ba80a7b.patch";
      sha256 = "sha256-GmgATsRlj1FePmw3+AoWEMZIo2eujHYewKQCx583qbU=";
    })
  ];

  nativeBuildInputs = [ meson pkg-config ninja ];

  buildInputs = [ lua5_2 pcre2 SDL2 freetype agg reproc ];
}
```

I'm happy to use either of these, tbh.
