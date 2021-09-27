From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nextcloud.home on different drive than nix store
Date: Mon, 27 Sep 2021 05:17:37 +0000
Message-ID: <139469.c927539485@nixpkgs.nixlore.dev>
In-Reply-To: <139469@nixpkgs.nixlore.dev>
References: <139469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139469#issuecomment-927539485
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just convenience, as you can see from my partition layout, my big data drive with raid is mounted as /home .
For some reason bind mounting did not work, but the tempfs solution did, as far as I understand like this the service cannot access /home too but sees a tempfs mounted /home with only /home/nextcloud which is rw .
https://github.com/systemd/systemd/issues/7153
I think this is good enough but if you have a better suggestion, please let me know.
