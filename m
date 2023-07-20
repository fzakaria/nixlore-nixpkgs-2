From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: fails to find libGLESv2.so.2, which causes gpu acceleration to be disabled
Date: Thu, 20 Jul 2023 12:23:16 +0000
Message-ID: <243372.c1643829674@nixpkgs.nixlore.dev>
In-Reply-To: <243372@nixpkgs.nixlore.dev>
References: <243372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243372#issuecomment-1643829674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Adding `ln -sf libGLESv2.so $out/lib/vscode/libGLESv2.so.2` to `postInstall` fails with different error messages, so probably there's something broken with the vendored library:

I would guess that's because the drivers to not abi match. I would recommend to rm the vendored shared object and symlink libglvnd to the correct location.

Also we should investigate if we can remove/replace the other vendored libraries.
