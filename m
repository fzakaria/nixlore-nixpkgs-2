From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Tue, 15 Mar 2022 15:39:59 +0000
Message-ID: <156510.c1068135549@nixpkgs.nixlore.dev>
In-Reply-To: <156510@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#issuecomment-1068135549
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openssl dylib install names are somehow incorrect. I wrote a long and careful message about the cause and how to fix it, and then discovered that it has already been fixed upstream: https://github.com/openssl/openssl/commit/597d24e2ab395991cb2048529714ea534c173591. On top of this patch, the `allowedRequisites` of stdenv for aarch64-darwin now have to include `openssl.lib`, presumably due to `sigtool`. With [both of these changes](https://github.com/thefloweringash/nixpkgs/commits/stdenv-darwin-openssl-libdir), I can build `stdenv` and `hello`.
