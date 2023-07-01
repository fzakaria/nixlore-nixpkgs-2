From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drawterm: 2023-03-05 -> 2023-06-27, drawterm-wayland, and audio fixes
Date: Sat, 01 Jul 2023 17:47:49 +0000
Message-ID: <240170.c1616018125@nixpkgs.nixlore.dev>
In-Reply-To: <240170@nixpkgs.nixlore.dev>
References: <240170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240170#issuecomment-1616018125
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> darwin fails to build on ofborg. Not sure how to mark this correctly.
> 
> ```
> /usr/bin/ibtool --compile drawterm.app/MainWindow.nib MainWindow.xib
> xcode-select: error: no developer tools were found at '/Applications/Xcode.app', and no install could be requested (perhaps no UI is present), please install manually from 'developer.apple.com'.
> make[1]: *** [Makefile:17: drawterm.app/MainWindow.nib] Error 1
> make[1]: Leaving directory '/private/tmp/nix-build-drawterm-unstable-2023-06-27.drv-0/drawterm-36debf4/gui-cocoa'
> make: *** [Makefile:75: gui-cocoa/libgui.a] Error 2
> error: builder for '/nix/store/2qvmm03jan6if9sac1628k97r7sc8b96-drawterm-unstable-2023-06-27.drv' failed with exit code 2;
> ```

Yes the ofborg and hydra builders will not be able to build this due to the XCode requirement, which is commented in the code. I have the meta property set to avoid having hydra attempt to build these
