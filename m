From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: refactor
Date: Mon, 22 Jan 2024 22:29:37 +0000
Message-ID: <179301.c1904941268@nixpkgs.nixlore.dev>
In-Reply-To: <179301@nixpkgs.nixlore.dev>
References: <179301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179301#issuecomment-1904941268
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks equivalent with the following, though.

```nix
  configureFlags = [
    "--with-boost" # or (lib.withFeature true "boost")
    "--with-bzip2"
    "--with-lzma"
    "--with-sqlite3"
    "--with-zlib"
    "--with-os-features=getrandom,getentropy"
    (lib.optionalString stdenv.cc.isClang "--cc=clang")
    extraConfigureFlags
  ];

  configureScript = "python configure.py";
```
