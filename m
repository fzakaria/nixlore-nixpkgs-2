From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screeninfo: is broken on X11
Date: Wed, 24 Aug 2022 16:03:03 +0000
Message-ID: <186978.c1225926376@nixpkgs.nixlore.dev>
In-Reply-To: <186978@nixpkgs.nixlore.dev>
References: <186978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186978#issuecomment-1225926376
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing `find_library()` calls seems sensible, I will try to make a PR.

A workaround for now (e.g. for remarkable-mouse users) is to set $LD_LIBRARY_PATH to `${xorg.libX11}/lib:${xorg.libXinerama}/lib:${xorg.libXrandr}/lib`, but that probably isn't usable within the library itself.
