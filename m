From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cro-mag-rally: init at 3.0.0
Date: Thu, 07 Jul 2022 13:28:50 +0000
Message-ID: <179978.c1177615840@nixpkgs.nixlore.dev>
In-Reply-To: <179978@nixpkgs.nixlore.dev>
References: <179978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179978#issuecomment-1177615840
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this (I didn't test that):
```nix
postInstall = ''
  install -Dm644 $src/packaging/cromagrally.desktop $out/share/applications/cromagrally.desktop
  install -Dm644 $src/packaging/cromagrally-desktopicon.png $out/share/pixmaps/cromagrally-desktopicon.png
'';
```

This way people can launch the game from their desktop environment and not just from a terminal.
