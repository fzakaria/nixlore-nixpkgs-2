From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: fix cross-compile support
Date: Sat, 27 Feb 2021 02:39:22 +0000
Message-ID: <114411.c786989776@nixpkgs.nixlore.dev>
In-Reply-To: <114411@nixpkgs.nixlore.dev>
References: <114411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114411#issuecomment-786989776
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl 
> ... or have --with-bjam=${boost-build}/bin/b2

I just realized that there is already `boost-build` in nixpkgs. I tried to upgrade it and it successfully builds `boost`.
I prefer this approach, but it will cause a mass rebuild once `boost-build` is upgraded (if a new `boost` release requires a new `boost-build`).

Otherwise, if we want to minimize rebuilds when adding a new `boost` version, maybe we should apply this:
> `+    sed '2iexport CXX=$CXX_FOR_BUILD' -i ./tools/build/src/engine/build.sh`

What do you think?
