From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Thu, 14 Sep 2023 07:56:20 +0000
Message-ID: <235990.c1718948845@nixpkgs.nixlore.dev>
In-Reply-To: <235990@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#issuecomment-1718948845
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anka-213 Internally, on any system, Nixpkgs considers static builds to be cross-compiling, since it invokes static libraries. If it weren't "cross-compiled", Nix would have to build a static _compiler_ and static _host_ libraries for configure-time and build-time tools as well, wasting precious space and time.

On Darwin specifically, there is no stable syscall interface, meaning `libSystem.dylib` has to remain dynamically loaded, which requires a reference "cross `libSystem`"
