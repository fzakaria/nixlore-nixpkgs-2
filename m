From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jack,pulseaudio: fix pulse connection to jackd service
Date: Sun, 02 Aug 2020 07:11:27 +0000
Message-ID: <93431.c667638536@nixpkgs.nixlore.dev>
In-Reply-To: <93431@nixpkgs.nixlore.dev>
References: <93431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93431#issuecomment-667638536
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sorki 

> This fixes the case when Jack Audio Daemon is running
as a service via services.jack.jackd and Pulseaudio
running as a user service.

Ok, I've added the following configuration rebooted and sound works for me without this PR
```nix
  services.jack.jackd.enable = true;
  users.extraUsers.gnidorah.extraGroups = [ "jackaudio" ];
  hardware.pulseaudio.enable = true;
  hardware.pulseaudio.systemWide = false;
```
Could you please provide a case when this PR is needed? Which programs to use for test etc?
