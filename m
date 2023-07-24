From: "joaojacome" <joaojacome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: fails to find libGLESv2.so.2, which causes gpu acceleration to be disabled
Date: Mon, 24 Jul 2023 16:20:05 +0000
Message-ID: <243372.c1648222563@nixpkgs.nixlore.dev>
In-Reply-To: <243372@nixpkgs.nixlore.dev>
References: <243372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243372#issuecomment-1648222563
X-GitHub-Login: joaojacome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@999eagle 

Adding `libglvnd` to the library path did the trick for me, thanks!

```nix
pkgs.vscodium.overrideAttrs(old: {
  libPath = lib.makeLibraryPath [pkgs.libglvnd];
})
```
