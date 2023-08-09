From: "anilanar" <anilanar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: fails to find libGLESv2.so.2, which causes gpu acceleration to be disabled
Date: Wed, 09 Aug 2023 15:24:06 +0000
Message-ID: <243372.c1671620608@nixpkgs.nixlore.dev>
In-Reply-To: <243372@nixpkgs.nixlore.dev>
References: <243372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243372#issuecomment-1671620608
X-GitHub-Login: anilanar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing the last PR fixed it for wayland/`NIXOS_OZONE_WL` but broke it for others?

Edit:

I can confirm that I have gpu acceleration when I pin vscode nixpkgs to e8d56b900b2fb1d2237b5511d8a6e1d544943744 which is the parent commit of #245705.

I also tried the following, linking libglvnd's libGLESv2 into vscode directory. The error changed and terminal rendering completely broke with a black screen:
```
      postInstall = ''
        ln -sf ${pkgs.libglvnd}/lib/libGLESv2.so $out/lib/vscode/libGLESv2.so
      '';
```
