From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses-5's symlink approach to providing libtinfo.so is broken
Date: Tue, 11 Aug 2020 06:52:10 +0000
Message-ID: <89769.c671764006@nixpkgs.nixlore.dev>
In-Reply-To: <89769@nixpkgs.nixlore.dev>
References: <89769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89769#issuecomment-671764006
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > They delete `libncurses{,w}.so`, are those symlinks in that case?
> 
> They delete the symlinks `libncurses.so -> libncurses.so.6`, `libncursesw.so -> libncursesw.so.6` and replace them with files containg `INPUT(libncurses.so.6 -ltinfo)`, `INPUT(libncursesw.so.6 -ltinfo)`.
> 
> > Could patchelf get confused when it it find those linker scripts or will it always use a more specific `libncursesw.so.${version}` file?
> 
> `libncursesw.so.6` is not “more specific” than `libncursesw.so`. The former is the soname stored in executables and loaded at runtime; the latter is found by `ld` at build time. `patchelf` should never see `libncursesw.so`.
> 
> #95141 is my proposal in the form of a patch, tested insofar as it results in a functioning `bash` linked against `libncursesw.so.6` and `libtinfow.so.6`. (I have no idea whether `.dylib` and `.dll` should get similar treatments as `.so` here, so I’ve left those as is.)

Ok. This should be also the case for common pre-compiled applications that we patch with `autopatchelfHook`? We don't compile all applications from source.
