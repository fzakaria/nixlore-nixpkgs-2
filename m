From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.poetry-core: fix build with newer clang
Date: Tue, 30 May 2023 06:44:17 +0000
Message-ID: <234864.c1567856490@nixpkgs.nixlore.dev>
In-Reply-To: <234864@nixpkgs.nixlore.dev>
References: <234864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234864#issuecomment-1567856490
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An equivalent patch is

```nix
  postPatch = ''
    sed -i '13s/NULL/0/' \
      tests/masonry/builders/fixtures/extended/extended/extended.c \
      tests/masonry/builders/fixtures/src_extended/src/extended/extended.c \
      tests/masonry/builders/fixtures/extended_with_no_setup/extended/extended.c
  '';
```

So indeed, only the tests are affected. We could also send a proper fix upstream.
