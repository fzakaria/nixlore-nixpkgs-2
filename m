From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission leaks memory
Date: Thu, 22 Dec 2022 13:36:48 +0000
Message-ID: <207047.c1362849153@nixpkgs.nixlore.dev>
In-Reply-To: <207047@nixpkgs.nixlore.dev>
References: <207047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207047#issuecomment-1362849153
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should report that to debian then.
> 
> So we have a bunch of options:
> 
>     1. fix the patch
> 
>     2. drop the patch and use `openssl_1_1`
> 
>     3. drop the patch and use either `openssl_legacy`
> 
> 
> `openssl_1_1` kind of sucks, because `libevent`, which is in transmission's `buildInputs` propagates `openssl` (aka `openssl_3`), so we'd end up with two different major versions of openssl instead of just two times openssl 3.x with different configs. although `openssl_legacy` also isn't ideal, because it enables the legacy provider everywhere, instead of only where it's needed, like the patch does.

I've opted for option 3 for my setup as a quick fix in an overlay, which seems to work.

If you have time in the next week or two, I think that's soon enough, because this issue has been in a ubuntu release for half a year, so apparently it doesn't affect most users too badly. Although I have seen issues reported upstream, which I'd attribute to this, if I had to guess. Can try to find links, if anyone interested.
