From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Wed, 13 Jan 2021 18:30:16 +0000
Message-ID: <101864.c759636446@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-759636446
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domust If I'm not wrong that will install the systemd units and the software the units run (i.e. `nordvpnd`), but `nordvpn` is the CLI tool for the user to call, so for that to be added to the path in the user environment you would need `environment.systemPackages`.

For example, for blueman [these lines](https://github.com/NixOS/nixpkgs/blob/3ef74a35656d03f380a84bd23555fe4bf5e340bd/nixos/modules/services/desktops/blueman.nix#L19-L23) show adding the user executables, the DBus configuration and the systemd units respectively.
