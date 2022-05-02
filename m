From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Mon, 02 May 2022 23:19:45 +0000
Message-ID: <171274.c1115459919@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1115459919
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Staring at the void some more, apparently [the stamps](https://gitlab.gnome.org/GNOME/mm-common/-/blob/1e163f565e907d71cbec98728aaa74ce2241adaf/am_include/generate-binding.am#L84) are responsible for creating the `.cc` files.

I was able to generate the file (`gstreamer/gstreamermm/allocator.cc`) using:
```nix
  preBuild = ''
    make -C gstreamer/src .stamps/allocator.stamp "''${makeFlagsArray[@]}"
  '';
```
Though it later fails in `buildPhase` on
```
In file included from allocator.cc:6:
../gstreamermm/allocator.h:30:10: fatal error: gstreamermm/object.h: No such file or directory
   30 | #include <gstreamermm/object.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~
```
