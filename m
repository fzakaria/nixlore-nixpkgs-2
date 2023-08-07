From: "chrisseto" <chrisseto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sabnzbd: 3.7.2 -> 4.0.3
Date: Mon, 07 Aug 2023 23:27:19 +0000
Message-ID: <243628.c1668700258@nixpkgs.nixlore.dev>
In-Reply-To: <243628@nixpkgs.nixlore.dev>
References: <243628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243628#issuecomment-1668700258
X-GitHub-Login: chrisseto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried this bump myself using `overrideAttrs` and sabnzbd fails to start:

```
Aug 07 23:24:20 nixos systemd[1]: Starting sabnzbd server...
Aug 07 23:24:20 nixos sabnzbd[1875262]: Not all required Python modules are available, please check requirements.txt
Aug 07 23:24:20 nixos sabnzbd[1875262]: Missing module: sabctools
Aug 07 23:24:20 nixos sabnzbd[1875262]: You can read more at: https://sabnzbd.org/wiki/installation/install-off-modules
Aug 07 23:24:20 nixos sabnzbd[1875262]: If you still experience problems, remove all .pyc files in this folder and subfolders
Aug 07 23:24:20 nixos systemd[1]: sabnzbd.service: Control process exited, code=exited, status=1/FAILURE
Aug 07 23:24:20 nixos systemd[1]: sabnzbd.service: Failed with result 'exit-code'.
Aug 07 23:24:20 nixos systemd[1]: Failed to start sabnzbd server.
```

Looks like there will need to be some changes to the python env.
