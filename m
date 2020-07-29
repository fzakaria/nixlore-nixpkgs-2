From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix cflags for finding C++ headers
Date: Wed, 29 Jul 2020 09:09:23 +0000
Message-ID: <94160.c665540701@nixpkgs.nixlore.dev>
In-Reply-To: <94160@nixpkgs.nixlore.dev>
References: <94160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94160#issuecomment-665540701
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you want to build with clang, generally it seems good to use `overrideCC stdenv clang` instead of the gcc stdenv.  At least for my use cases it removed the need for hacks like these
```
# This compiler is not using the Nix wrappers, so it needs some help to find things.
```
