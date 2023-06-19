From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: fix crosscompilation for 16.x
Date: Mon, 19 Jun 2023 17:34:23 +0000
Message-ID: <238597.c1597528982@nixpkgs.nixlore.dev>
In-Reply-To: <238597@nixpkgs.nixlore.dev>
References: <238597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238597#issuecomment-1597528982
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks; looks like we forgot to apply #226551 to `llvmPackages_16`.

Would you mind copying the [`stdenv.buildPlatform.canExecute` change](https://github.com/NixOS/nixpkgs/pull/226551/files#diff-aaa35d68512c62164bdfc12f65685eae233d764c393a88b9f438bae1fb596b05L39) from that PR as well? (It looks like we're not running into the `maybe-uninitialized` warning with LLVM 16 so we can leave that bit out)
