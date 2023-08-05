From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Sat, 05 Aug 2023 08:19:19 +0000
Message-ID: <247245.c1666437666@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1666437666
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, from https://github.com/NixOS/nixpkgs/pull/245475#issuecomment-1652686302

```
"aarch64-unknown-linux-gnu-gcc\" \"-O3\" .. \"-fPIC\" \"-m64\"
 ^^^^^^^                                                ^^^^
```

one of these things is not like the other.  I've seen this before: `buildPlatform` `CFLAGS` being passed to the `hostPlatform`'s compiler.

When I tried troubleshooting #245475 I was so focused on trying to minimize the change to see what part of it caused the issue that I failed to, you know, look closely at the error message.

80% done building LLVM.
