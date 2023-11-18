From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (22.11) openrazer module doesn't make user service available
Date: Sat, 18 Nov 2023 12:46:14 +0000
Message-ID: <224371.c1817499814@nixpkgs.nixlore.dev>
In-Reply-To: <224371@nixpkgs.nixlore.dev>
References: <224371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224371#issuecomment-1817499814
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update: still not working as expected in 23.05. Using service exec line to run the service works without any issues (the file is created, just not used by systemd). Checked journalctl because this is getting on my nerves again and this is what came up:
> 
> ```
> journalctl -b 0 | grep openrazer
> Okt 10 13:21:29 snowstorm systemd[1714]: openrazer-daemon.service: Failed to open /home/paul/.config/systemd/user/openrazer-daemon.service: No such file or directory
> ```
> 
> so it seems like running the service/making it run on default.target works, it just doesn't use the derivations output to run it?

Do you have `hardware.openrazer.users = [ "youruser" ];` somewhere on your conifg?

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/openrazer.nix#L98
