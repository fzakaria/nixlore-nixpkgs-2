From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan service: use powerUpCommands
Date: Tue, 28 Sep 2021 13:17:51 +0000
Message-ID: <97362.c929201299@nixpkgs.nixlore.dev>
In-Reply-To: <97362@nixpkgs.nixlore.dev>
References: <97362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97362#issuecomment-929201299
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, it seems like the interface gets reset later on in the boot process.

My manual solution, but with a systemd link file:
```nix
  # enables wake on lan
  systemd.network.links."50-wol" = {
    enable = true;
    matchConfig = {
      MACAddress = "00:00:00:00:00:00";
    };
    linkConfig = {
      NamePolicy = "kernel database onboard slot path";
      MACAddressPolicy = "persistent";
      WakeOnLan = "magic";
    };
  };
```
Based on this here: https://wiki.archlinux.org/title/Wol#systemd.link
