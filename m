From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser / QtWebEngine is out of date? (Chromium 69.0.3497.128)
Date: Sun, 26 Jul 2020 21:37:16 +0000
Message-ID: <90220.c664043691@nixpkgs.nixlore.dev>
In-Reply-To: <90220@nixpkgs.nixlore.dev>
References: <90220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90220#issuecomment-664043691
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a [draft pr](https://github.com/petabyteboy/nixpkgs/pull/1) to update qt to 5.15, not 100% ready but qutebrowser works fine. You can simply pull in from my flake, optionally using my cachix:
```
# optional, assuming cachix is already installed (recommended as webengine takes a long time to build)
cachix use nrdxp

# only needed if not using nixFlakes package locally
nix-shell '<nixpkgs>' -A nixFlakes

# install qutebrowser 1.3.1 with qt5-webengine 5.15
nix --option experimental-features "nix-command flakes ca-references" profile install "github:nrdxp/nixflk/qt515#qutebrowser"
```
