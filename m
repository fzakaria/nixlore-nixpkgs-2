From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poco: 1.11.1 -> 1.12.4
Date: Fri, 19 May 2023 04:48:53 +0000
Message-ID: <232340.c1553989818@nixpkgs.nixlore.dev>
In-Reply-To: <232340@nixpkgs.nixlore.dev>
References: <232340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232340#issuecomment-1553989818
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > After further research, I suspect something similar to [libexpat/libexpat#501](https://github.com/libexpat/libexpat/issues/501) is occuring in Poco; the applicable patch in Nixpkgs is this:
> 
> ```nix
>   # CMake files incorrectly calculate library path from dev prefix
>   # https://github.com/libexpat/libexpat/issues/501
>   postFixup = ''
>     substituteInPlace $dev/lib/cmake/expat-${version}/expat-noconfig.cmake \
>       --replace "$"'{_IMPORT_PREFIX}' $out
>   '';
> ```
> 
> I'll test the Poco package with a similar patch.

This wasn't working, so I turned off the `dev` output. It shouldn't affect the closure size too much.

On the plus side, `mumble` and `pothos` now build.
