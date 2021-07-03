From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastparquet: 0.5.0 -> 0.6.3
Date: Sat, 03 Jul 2021 20:55:14 +0000
Message-ID: <129140.c873468938@nixpkgs.nixlore.dev>
In-Reply-To: <129140@nixpkgs.nixlore.dev>
References: <129140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129140#issuecomment-873468938
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cramjam` on macos 10.15 fails with:

```
 = note: ld: library not found for -liconv
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```

Providing it with `libiconv` in the `buildInputs` solves it.

(`fastparquet` itself though can't be tested because of broken `smbprotocol`)
