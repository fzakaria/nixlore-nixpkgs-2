From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mangohud not worked
Date: Thu, 19 Aug 2021 12:48:02 +0000
Message-ID: <134679.c901886224@nixpkgs.nixlore.dev>
In-Reply-To: <134679@nixpkgs.nixlore.dev>
References: <134679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134679#issuecomment-901886224
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's strange. I added `addOpenGLRunpath.driverLink` to `LD_LIBRARY_PATH` in [#127469](https://github.com/NixOS/nixpkgs/pull/127469/commits/0bf03aee8985c2c56a8a61ed790790246a43b920) to support Nvidia cards. The way this library is loaded is impure though, and depends on how your system is set up.

Do you see `libXNVCtrl.so.0` under `/run/opengl-driver/lib`?

@ZerataX Is MangoHud still working on your computer with the Nvidia card?
