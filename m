From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium stable 84.0.4147.125 crashes on startup
Date: Thu, 13 Aug 2020 15:13:40 +0000
Message-ID: <95319.c673537471@nixpkgs.nixlore.dev>
In-Reply-To: <95319@nixpkgs.nixlore.dev>
References: <95319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95319#issuecomment-673537471
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, strange. I just looked at https://source.chromium.org/chromium/chromium/src/+/refs/tags/84.0.4147.125:third_party/fontconfig/README.chromium and according to that Chromium should use a bundled `fontconfig` based on `master` that's even newer than `2.13.91` (currently the latest tag).

If I get https://github.com/NixOS/nixpkgs/issues/95319#issuecomment-673372108 right we'd need:
```
    ln -s ${pkg.out}/etc/fonts/fonts.conf \
          $dst/../../fonts.conf
```
for `/etc/fonts/fonts.conf` and that part (or something similar) was removed as a side-effect of #93562.

Apart from that Chromium also provides `use_bundled_fontconfig` but using system dependencies for Chromium is unfortunately  a bad idea as it's too time consuming to maintain.
