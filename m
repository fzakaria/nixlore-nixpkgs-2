From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muchsync: 5 -> 6
Date: Sun, 20 Nov 2022 22:45:29 +0000
Message-ID: <201794.c1321264348@nixpkgs.nixlore.dev>
In-Reply-To: <201794@nixpkgs.nixlore.dev>
References: <201794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201794#issuecomment-1321264348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More normal ordering would be:

```
  pname = "muchsync";
  version = "6";
 

  src = fetchurl {
    url = "http://www.muchsync.org/src/${pname}-${version}.tar.gz";
    sha256 = "1k2m44pj5i6vfhp9icdqs42chsp208llanc666p3d9nww8ngq2lb";
  };

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ notmuch openssl sqlite xapian zlib ];

  passthru = {
    inherit version;
  };

  meta = ...
```
