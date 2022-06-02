From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Bluetooth not working (seems to be a bluez issue)
Date: Thu, 02 Jun 2022 17:15:35 +0000
Message-ID: <170573.c1145107975@nixpkgs.nixlore.dev>
In-Reply-To: <170573@nixpkgs.nixlore.dev>
References: <170573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170573#issuecomment-1145107975
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sadly `systemd.targets."bluetooth".after` does not solve the problem if you [erase the whole root at boot time](https://grahamc.com/blog/erase-your-darlings) and have `/var/lib/bluetooth` be a symlink to a persisted location instead. Apparently there should be an environment variable for specifying the state directory but I haven't found a good way to set that on NixOS yet.

@jansol 
I am currently doing an install similar to yours (grahamcs zfs setup). I googled a bit around and added the following as workaround for the moment.

``` nix
 fileSystems."/var/lib/bluetooth" = {
    device = "/persist/var/lib/bluetooth";
    options = [ "bind" "noauto" "x-systemd.automount" ];
    noCheck = true;
  };
```
which i found in a similar way on the [internet](https://github.com/etu/nixconfig/blob/f065c78d730842935c8a372cf31c8ecd01a0ab96/hosts/vps05/persistence.nix#L13) 

Maybe its helpful for you.
