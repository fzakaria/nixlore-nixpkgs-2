From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: moonlight-qt
Date: Sat, 29 Apr 2023 01:53:04 +0000
Message-ID: <228828.c1528458097@nixpkgs.nixlore.dev>
In-Reply-To: <228828@nixpkgs.nixlore.dev>
References: <228828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228828#issuecomment-1528458097
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds with this override:
```
moonlight-qt = pkgs.moonlight-qt.override { SDL2 = pkgs.SDL2.override { drmSupport = true; }; };
```
Looks like this PR may be the cause:
https://github.com/NixOS/nixpkgs/pull/227223
