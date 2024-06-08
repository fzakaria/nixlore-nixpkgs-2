From: "stusmall" <stusmall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-cpufreq: should start on boot if enabled
Date: Sat, 08 Jun 2024 18:06:39 +0000
Message-ID: <126320.c2156124649@nixpkgs.nixlore.dev>
In-Reply-To: <126320@nixpkgs.nixlore.dev>
References: <126320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126320#issuecomment-2156124649
X-GitHub-Login: stusmall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For others who might still be hitting this, I thought I was too.  When checking the logs I saw that power-profiles-daemon was starting up, causing auto-cpufreq to shut down.  I fixed this by adding: `services.power-profiles-daemon.enable = false;`

From looking at this code, and be kind with me here since I'm a nix beginner, [while this is off by default ](https://github.com/NixOS/nixpkgs/blob/cd18e2ae9ab8e2a0a8d715b60c91b54c0ac35ff9/nixos/modules/services/hardware/power-profiles-daemon.nix#L17) it is [enabled when using gnome](https://github.com/NixOS/nixpkgs/blob/cd18e2ae9ab8e2a0a8d715b60c91b54c0ac35ff9/nixos/modules/services/x11/desktop-managers/gnome.nix#L264).
[
I think the best action would be to add an assertion to give users a prompt like with tlp](https://github.com/NixOS/nixpkgs/blob/cd18e2ae9ab8e2a0a8d715b60c91b54c0ac35ff9/nixos/modules/services/hardware/power-profiles-daemon.nix#L35).  If this looks correct I can open a PR for it
