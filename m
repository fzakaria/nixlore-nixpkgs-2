From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine WOW builds don't support 32-bit gstreamer
Date: Mon, 19 Jun 2023 18:06:20 +0000
Message-ID: <132352.c1597563676@nixpkgs.nixlore.dev>
In-Reply-To: <132352@nixpkgs.nixlore.dev>
References: <132352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132352#issuecomment-1597563676
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to [7c37217a76ffc97c7dc5535d919f22dcc71f0d9b](https://github.com/NixOS/nixpkgs/pull/237206/commits/7c37217a76ffc97c7dc5535d919f22dcc71f0d9b)
with error 
```
Multiple messages like this
GStreamer-WARNING ... : Failed to load plugin ... wrong ELF class: ELFCLASS64
---
ERROR: Caught a segmentation fault while loading plugin file:
/nix/store/24plnj748vqm2a3v7wvhsj8h6fsvabsc-gst-plugins-bad-1.22.3/lib/gstreamer-1.0/libgstva.so
```
build log [working](https://hydra.nixos.org/log/n5rvpb3czfn2m35p7k2r74szhaf3qbx9-wine-wow-8.5.drv) vs [broken](https://hydra.nixos.org/log/bsh1rbslcxgrx6j2i65dfa8sdyf0pz0q-wine-wow-8.10.drv)
@SuperSamus have you tried using wineWow 8.10 with any 32-bit game? If so, do you have any errors like that one? It's weird.
