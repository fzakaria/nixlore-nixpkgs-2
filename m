From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Wed, 13 Mar 2024 10:31:42 +0000
Message-ID: <248547.c1994061755@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1994061755
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Personally, I think a better solution is to add pkgsGlibcLdFallback like I did in the new patch
>
> Just to make sure we're on the same page: I suppose this would mean spending compute on the bootstrap again, just for the sake of some steam/cuda?

Yes, otherwise, in the worst case, you'd have to manually recursively deep-override `glibc` for each dependency of the package where you want to use `LD_FALLBACK_PATH`.
To me that seems much harder than just re-bootstrapping.
