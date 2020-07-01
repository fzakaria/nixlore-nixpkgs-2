From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: now builds and runs on osx
Date: Wed, 01 Jul 2020 08:45:54 +0000
Message-ID: <91882.c652283308@nixpkgs.nixlore.dev>
In-Reply-To: <91882@nixpkgs.nixlore.dev>
References: <91882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91882#issuecomment-652283308
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 what command did you use to reproduce this? I'm very new here so still trying to navigate the tooling. :)
> 
> I was just using `nix-build -A pidgin` and `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
> 
> And would this be the appropriate PR to fix that problem or should I open a new PR?

You can reproduce it by `sandbox = true` in `$HOME/.config/nix/nix.conf` or in your system-config nix.conf if you are an unprivileged user on a multi-user nix installation (in other words when you have a nix-daemon running). I don't know what are our policies are for macOS right now and if hydra has sandboxes enabled or not. I am only using a macOS vm occasionally and just copied my configuration over from Linux. For now I just trust of ofborg to be the ground truth: 

@GrahamcOfBorg build pidgin
