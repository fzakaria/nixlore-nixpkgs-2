From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sasquatch: drop blanket -Werror (fix gcc-11 build)
Date: Fri, 24 Sep 2021 20:57:01 +0000
Message-ID: <139350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139350
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed build failure on gcc-11:

    $ nix-build -E 'with import ./.{}; sasquatch.override { stdenv = gcc11Stdenv; }'
    unsquashfs.c:1908:5:
      error: this 'if' clause does not guard... [-Werror=misleading-indentation]
     1908 |     if(swap)
          |     ^~

Let's defer warning squashing and code fixes to upstream.

Cc @Pamplemousse

---
GitHub: https://github.com/NixOS/nixpkgs/pull/139350
base-commit: ad6254f6747d2ebe9ed9729d3ce4ae47d8f85aa5
