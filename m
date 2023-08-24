From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libcxxabi on Darwin
Date: Thu, 24 Aug 2023 11:58:32 +0000
Message-ID: <251091.c1691542091@nixpkgs.nixlore.dev>
In-Reply-To: <251091@nixpkgs.nixlore.dev>
References: <251091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251091#issuecomment-1691542091
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping. I agree with the assessment on this. This was a gap in my testing. I only made sure the stdenv with clang 16 still built and static builds still worked. I missed checking non-stdenv builds. (Though I’m increasingly of the opinion that Darwin should always use the stdenv libc++ and libc++abi regardless of compiler version.)

I’ve made the required changes locally. Once I’ve confirmed it builds, I’ll open a PR with the fix.

Edit: If @deejayem opens one, that’s also fine. I won’t be able to check the build status until this evening EDT.
