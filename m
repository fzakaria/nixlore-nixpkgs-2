From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootstrap-tools: disable iconv for the `hello` test
Date: Tue, 08 Feb 2022 00:55:22 +0000
Message-ID: <158517.c1032100848@nixpkgs.nixlore.dev>
In-Reply-To: <158517@nixpkgs.nixlore.dev>
References: <158517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158517#issuecomment-1032100848
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it failed with the same error anyway: https://github.com/NixOS/nixpkgs/pull/158530#issuecomment-1032094086

`stdenvBootstrapTools.aarch64-darwin.test` doesn't seem to be built on hydra, I'm not sure if it's even a valid job on that platform.

I won't bother merging the revert for now but I'll check the `aarch64-darwin` jobset after the next eval to see if this may have broken anything.

____

@jonringer @vcunat Can we merge `aarch64-darwin` into the `nixpkgs/trunk` jobset? Kind of odd that it's included in the `nixpkgs/staging-next` jobset but not `nixpkgs/trunk`, it's rather easy to miss.
