From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission leaks memory
Date: Tue, 20 Dec 2022 23:23:54 +0000
Message-ID: <207047.c1360456283@nixpkgs.nixlore.dev>
In-Reply-To: <207047@nixpkgs.nixlore.dev>
References: <207047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207047#issuecomment-1360456283
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should report that to debian then.

So we have a bunch of options:
1. fix the patch
2. drop the patch and use `openssl_1_1`
3. drop the patch and use either `openssl_legacy`

 `openssl_1_1` kind of sucks, because `libevent`, which is in transmission's `buildInputs` propagates `openssl` (aka `openssl_3`), so we'd end up with two different major versions of openssl instead of just two times openssl 3.x with different configs.
although `openssl_legacy` also isn't ideal, because it enables the legacy provider everywhere, instead of only where it's needed, like the patch does.
