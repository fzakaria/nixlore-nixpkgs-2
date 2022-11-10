From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthingtray: error loading plasmoid's QML
Date: Thu, 10 Nov 2022 11:22:06 +0000
Message-ID: <199596.c1310136382@nixpkgs.nixlore.dev>
In-Reply-To: <199596@nixpkgs.nixlore.dev>
References: <199596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1310136382
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd investigate this by comparing the environment of your terminal to the environment of autostart's `.desktop` file - try to override the `ExecStart=syncthing` line to something like:
```
Exec=sh -c 'env > ~/syncthing-autostart.env; syncthing <other-args>'
```
