From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho-ports: 2020-07-14 -> 2021-03-15
Date: Fri, 19 Mar 2021 09:37:17 +0000
Message-ID: <116608.c802690789@nixpkgs.nixlore.dev>
In-Reply-To: <116608@nixpkgs.nixlore.dev>
References: <116608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116608#issuecomment-802690789
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Vitalium uses dlopen to find `libfftw3f.so`, otherwise it uses fallback, how would we go about this?
> It can't directly link to it because of the GPL
> 
> Can we somehow wrap library? ¯×¯
> 
> To test if it uses fftw3 i did this:
> 
> ```
> > DEBUGGER='ltrace -e dlopen' LD_LIBRARY_PATH="/nix/store/k4la012nqx1fql8wik7rvxd57r6zjn4s-fftw-single-3.3.9/lib" ardour6
> ...
> vitalium_lv2.so->dlopen("libfftw3f.so", 2)                      = 0x7f65f098ab60
> ...
> ```
> 
> ```
> > DEBUGGER='ltrace -e dlopen' ardour6
> ...
> vitalium_lv2.so->dlopen("libfftw3f.so", 2)                      = 0
> ...
> ```

You can use patchelf on this this library to extend the RPATH. Have a look at pkgs/applications/misc/alacritty/default.nix on how to do this.
