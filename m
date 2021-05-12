From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: added sound.hdaJackRetask option
Date: Wed, 12 May 2021 13:02:36 +0000
Message-ID: <122497.c839754269@nixpkgs.nixlore.dev>
In-Reply-To: <122497@nixpkgs.nixlore.dev>
References: <122497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122497#issuecomment-839754269
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hdajackretask` creates a `modprobe.conf` patch file. It is not intended to be used as a `systemd` service.
It is hard to serialize `systemd` services.

If `hdajackretask` isn't working properly under NixOS, you can try running it on another distro and then copy its output into `boot.extraModprobeConfig` under NixOS.
