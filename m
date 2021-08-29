From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/noXlibs breaks gtk2 / gtk3 / gtk4
Date: Sun, 29 Aug 2021 04:07:25 +0000
Message-ID: <135810.c907725738@nixpkgs.nixlore.dev>
In-Reply-To: <135810@nixpkgs.nixlore.dev>
References: <135810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135810#issuecomment-907725738
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`adoptopenjdk-bin` uses `autoPatchelfHook` to link X11 libraries.  We may able to use `patchelf --remove-needed` to tell `autoPatchelfHook` not requireing X11, or just ignore errors by `autoPatchelfIgnoreMissingDeps`.  `adoptopenjdk-bin` works just fine without X11 libraries unless classes using X11 is used.
