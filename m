From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano package not working once installed
Date: Sun, 04 Oct 2020 15:13:09 +0000
Message-ID: <91431.c703269808@nixpkgs.nixlore.dev>
In-Reply-To: <91431@nixpkgs.nixlore.dev>
References: <91431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91431#issuecomment-703269808
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a follow up to what compiler to use.

Before my original patch to use the buildtime compiler, it used the one out of your environment. This was problematic as there is not guarantee that the code produced with that compiler was compatible with code produced with the other compiler.

This was especially true when running nix on a non-NixOS system (such as our super computer cluster at Compute Canada, where it wouldn't run at all), but it can also be true on NixOS as there are C++ compatibility issues that makes mixing things not recommended. To get an idea of the issues, see, for example,

https://gcc.gnu.org/onlinedocs/libstdc++/manual/abi.html
https://lwn.net/Articles/632118/

At the time I figured capturing the buildtime compiler was the ultimate solution to this mess, as it would be 100% compatible with the package itself. Since learning about cross compilation, I now know we actually want the runtime version of the buildtime compiler. Ugh. So far no one cross compiled theano and noticed this though.  :grin:
