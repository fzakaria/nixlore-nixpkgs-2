From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add randomizedDelaySec, persistent options to nix-gc and auto-upgrade
Date: Tue, 29 Dec 2020 21:58:43 +0000
Message-ID: <107805.c752255214@nixpkgs.nixlore.dev>
In-Reply-To: <107805@nixpkgs.nixlore.dev>
References: <107805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107805#issuecomment-752255214
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you config:
```
  nix.gc.automatic = true;
  nix.gc.options = "--delete-older-than 1w";
  nix.gc.dates = "Sat 03:15";
  systemd.timers.nix-gc.timerConfig.Persistent = true;
```
Oh, I see I could set Persistent directly in my configuration.nix! :) I didn't know it can be so easy :)

But fix it in core is definitely better, at least for users and discoverability of the configuration.

Will split it to two merge requests and apply your suggested changes.
