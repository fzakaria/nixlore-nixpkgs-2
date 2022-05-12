From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Bluetooth not working (seems to be a bluez issue)
Date: Thu, 12 May 2022 22:24:21 +0000
Message-ID: <170573.c1125473579@nixpkgs.nixlore.dev>
In-Reply-To: <170573@nixpkgs.nixlore.dev>
References: <170573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170573#issuecomment-1125473579
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly `systemd.targets."bluetooth".after` does not solve the problem if you [erase the whole root at boot time](https://grahamc.com/blog/erase-your-darlings) and have `/var/lib/bluetooth` be a symlink to a persisted location instead. Apparently there should be an environment variable for specifying the state directory but I haven't found a good way to set that on NixOS yet.
