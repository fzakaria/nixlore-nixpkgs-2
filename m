From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Wed, 13 Jan 2021 06:02:46 +0000
Message-ID: <101864.c759226435@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-759226435
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domust I'm not overly familiar with the correct way in NixOS yet, but I believe you need to also have `environment.systemPackages = [ pkgs.nordvpn ];` to have the package in your path, as `systemd.packages` will only handle the systemd units. If you do that you should be able to run `nordvpn`.

~~Also, the systemd units are `nordvpn.service` and `nordvpn.socket` (without the `d`), which is why `systemctl status nordvpnd` would report "not found".~~ Edit: The units indeed *do* have the `d`, so I'm not sure why it reports "service not found". I misremembered it as not having the `d` as the previous manually written units were named `systemd.(services|sockets).nordvpn`.

Lastly, I should probably clarify that I managed to get the service and CLI tool to run (start and produce output), but not to run *correctly*, as they still produce errors I unfortunately haven't been able to try fixing yet.
