From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Sat, 25 Nov 2023 01:15:21 +0000
Message-ID: <181145.c1826176185@nixpkgs.nixlore.dev>
In-Reply-To: <181145@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#issuecomment-1826176185
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing notes (Thanksgiving edition):
- I could swear the realmd package would build properly, but I guess not? (its the same hashes!) Added one line fix to preConfigure to get it to build.

- Discovery: Realmd throws a fit if you dont have polkit installed which means anything that doesnt have a GUI. [No ones fixed this yet.](https://bugs.freedesktop.org/show_bug.cgi?id=90683). Need to make the nixos module enable polkit as well.

- The realmd config has broken paths (apparently?) due to double substitution of some kind (from normal linux paths to nix store paths). Will need to fix this.

Hopefully I can work more on this tomorrow. (I will gladly accept help!)
