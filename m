From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-todo: Apply patch to fix build race condition
Date: Tue, 09 Nov 2021 10:30:37 +0000
Message-ID: <145177.c964017806@nixpkgs.nixlore.dev>
In-Reply-To: <145177@nixpkgs.nixlore.dev>
References: <145177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145177#issuecomment-964017806
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though fetching `https://cgit.freebsd.org/ports/plain/deskutils/gnome-todo/files/patch-src_meson.build?id=a4faaf6cf7835014b5f69a337b544ea4ee7f9655` might be better.

I tried to use this patch:
```
  patches = [
     # fix build race bug https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=257667                                                              
     (fetchpatch {
      url = "https://cgit.freebsd.org/ports/plain/deskutils/gnome-todo/files/patch-src_meson.build?id=a4faaf6cf7835014b5f69a337b544ea4ee7f9655\
    ";                                                                                                                                             
      sha256 = "sha256:1dsn89bqggmap9fg14dy1j16clsd19bvczrdpqpg0r93mxxk4b80";                                                                  
    })                                                                                                                                         
  ];
```
But now it tries to patch the `meson.build` file in the root directory... what gives? Why does it strip the `src` component? I even set the `stripLen` argument to `0` explicitly.

```
applying patch /nix/store/l3yaa5rijxfcikwcx36i3nhiljp12qmc-patch-src_meson.build?id=a4faaf6cf7835014b5f69a337b544ea4ee7f9655
patching file meson.build
Hunk #1 FAILED at 16.
Hunk #2 FAILED at 41.
```
