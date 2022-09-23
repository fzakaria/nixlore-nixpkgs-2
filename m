From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pkgsMusl.firefox: fix build
Date: Fri, 23 Sep 2022 13:08:32 +0000
Message-ID: <191060.c1256190593@nixpkgs.nixlore.dev>
In-Reply-To: <191060@nixpkgs.nixlore.dev>
References: <191060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191060#issuecomment-1256190593
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had some spare time to look into dynamic dependency issue, and it is as intended by musl given the assumptions Mozilla made. Specifically, Mozilla assumes the linker will take a pathname `/path/libmozsandbox.so` and when found then put the shortname `libmozsandbox.so` into the namespace fulfilling the `DT_NEEDED libmozsandbox.so` in `libxul.so` and future `dlopen()` calls for that shortname. This behavior of searching beyond `LD_LIBRARY_PATH` for shortnames passed to `dlopen()` is a behavior [musl is strict about not doing](https://git.musl-libc.org/cgit/musl/tree/ldso/dynlink.c?id=dc9285ad1dc19349c407072cc48ba70dab86de45#n1183).

Updating `DT_RUNPATH` of `libxul.so` to include the `/nix/store/hash-firefox-unwrapped-version/lib/firefox/` should be a valid workaround. I think if Mozilla wanted to fix this the proper way would to be prepending `/nix/store/hash-firefox-unwrapped-version/lib/firefox/` to `LD_LIBRARY_PATH` and then `fork()` killing the parent before calling `dlopen()` should work I believe.
