From: "mediocregopher" <mediocregopher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: startup fails with `Could not create EGL display object`
Date: Thu, 08 Aug 2024 10:20:33 +0000
Message-ID: <122671.c2275469668@nixpkgs.nixlore.dev>
In-Reply-To: <122671@nixpkgs.nixlore.dev>
References: <122671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122671#issuecomment-2275469668
X-GitHub-Login: mediocregopher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Np, just joshing you a bit ;)

You can see the full context of my solution [here](https://dev.mediocregopher.com/loadout/tree/alacritty/default.nix?id=df6e00d2c4096b0de282bd1b2e0f93f1b69ebfe6). I'm creating a new `alacritty` derivation which wraps the one from nixpkgs (actually I create two, one for light mode and one for dark mode). I then add that to my environment [here](https://dev.mediocregopher.com/loadout/tree/default.nix?id=df6e00d2c4096b0de282bd1b2e0f93f1b69ebfe6#n163).

> If I understand this correctly, then all it's doing is overriding the way alacritty gets executedto ensure that it's using the LD stuff

Yes, exactly. What I'm doing is more or less equivalent to sticking a bash script at `~/bin/alacritty` (assuming `~/bin` is in my `PATH`), where that bash script is setting some environment variables and then calling the "real" alacritty.
