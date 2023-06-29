From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty does not include glibc in rpath
Date: Thu, 29 Jun 2023 07:24:04 +0000
Message-ID: <219213.c1612546142@nixpkgs.nixlore.dev>
In-Reply-To: <219213@nixpkgs.nixlore.dev>
References: <219213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219213#issuecomment-1612546142
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I've seen something like that with `cross`, but I haven't bother sending a fix upstream. What happens is that manual `--rpath` setting purges everything, so if you cross build it simply doesn't work the way alacritty's derivation is doing so.

Unfortunately there are serious problems with the `libgcc_s` in cross-compiled builds right now:

https://github.com/NixOS/nixpkgs/issues/240484

Fortunately there is a fix: #238154.  Now that that is taken care of I will work on this issue next.

@kchibisov, I think you have the right strategy with this idea: 

> postFixup = ''
>     patchelf --add-rpath "${libGL}/lib" $out/bin/alacritty
>   '';

... that is the first thing I will try.
