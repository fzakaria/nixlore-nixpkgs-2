From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 0.7.3 -> 2.1.8
Date: Wed, 03 May 2023 20:00:20 +0000
Message-ID: <208949.c1533655914@nixpkgs.nixlore.dev>
In-Reply-To: <208949@nixpkgs.nixlore.dev>
References: <208949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208949#issuecomment-1533655914
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `espanso-0.7.3` is currently broken on nixpkgs-unstable.
```
       > error[E0793]: reference to packed field is unaligned
       >    --> /build/espanso-0.7.3-vendor.tar.gz/tendril/src/tendril.rs:241:20
       >     |
       > 241 |                 if (*header).refcount.decrement() == 1 {
       >     |                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     |
       >     = note: fields of packed structs are not properly aligned, and creating a misaligned reference is undefined behavior (even if that reference is never dereferenced)
       >     = help: copy the field contents to a local variable, or replace the reference with a raw pointer and use `read_unaligned`/`write_unaligned` (loads and stores via `*p` must be properly aligned even when using raw pointers)
       >
       > error[E0793]: reference to packed field is unaligned
       >    --> /build/espanso-0.7.3-vendor.tar.gz/tendril/src/tendril.rs:958:9
       >     |
       > 958 |         (*self.header()).refcount.increment();
       >     |         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     |
       >     = note: fields of packed structs are not properly aligned, and creating a misaligned reference is undefined behavior (even if that reference is never dereferenced)
       >     = help: copy the field contents to a local variable, or replace the reference with a raw pointer and use `read_unaligned`/`write_unaligned` (loads and stores via `*p` must be properly aligned even when using raw pointers)
       >
       > For more information about this error, try `rustc --explain E0793`.
       > error: could not compile `tendril` due to 2 previous errors
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/99jxamy1ap48s6ispss4pxzq0zi29w05-espanso-0.7.3.drv'.
```
This branch works perfectly for me. This is what I did to test it. Note that I don't have much experience with espanso, as this was the first time I wanted to give it a try (but got stuck due to the build errors in 0.7.3).
```
$ nix shell .#espanso
$ espanso --version
espanso 2.1.8
$ espanso service start --unmanaged
$ espanso cmd search
```
I was able to add matches to `~/.config/espanso/match/base.yml`, which showed up in the search and expanded in text fields.

This is all under X11. I have not tested this on Wayland. `waylandSupport = false` or `waylandSupport = true` both seemed to work for me.

I've rebased the branch on nixpkgs-unstable and incorporated the suggestions. You can find the branch here: https://github.com/bobvanderlinden/nixpkgs/tree/espanso-update-2.1.8
