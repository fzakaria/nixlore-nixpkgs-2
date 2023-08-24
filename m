From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libcxxabi on Darwin
Date: Thu, 24 Aug 2023 09:46:50 +0000
Message-ID: <251091.c1691364117@nixpkgs.nixlore.dev>
In-Reply-To: <251091@nixpkgs.nixlore.dev>
References: <251091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251091#issuecomment-1691364117
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what you've provided is evidence that those two lines are what broke it: when you remove the lines you get a cache hit (and cache hit is evidence the build succeeds). So I think what is in error is supplying those arguments. Please can you also test `llvmPackages_16.libcxxabi` with and without the `-nostdlib` lines?
