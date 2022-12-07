From: "jbit" <jbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: add input and network service configs
Date: Wed, 07 Dec 2022 10:54:25 +0000
Message-ID: <204653.c1340780574@nixpkgs.nixlore.dev>
In-Reply-To: <204653@nixpkgs.nixlore.dev>
References: <204653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204653#issuecomment-1340780574
X-GitHub-Login: jbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The code looks good. @jbit can you help with testing?

Yup! I was in the middle of rebuilding my system with this change when I received  your message :smile: 

The change works great on my setup, thanks @ymatsiuk for taking a look at my issue report so quickly!

I'm not sure if there are automated tests you want me to run, but I tried the manual way as detailed below.

**Testing:**

I used a local nixpkgs checkout with `1d61d168a6fe30eb42c02fff8a097a5c224c7ec9` cherry picked on top.

After rebuilding, I ended up with a bluez package with the expected new symlinks:
```console
# ls -l /nix/store/gk5nwc6ilvgl5da96xkfgffc460y1x6g-bluez-5.64/etc/bluetooth/
total 0
lrwxrwxrwx 1 root root 25 Jan  1  1970 input.conf -> /etc/bluetooth/input.conf
lrwxrwxrwx 1 root root 24 Jan  1  1970 main.conf -> /etc/bluetooth/main.conf
lrwxrwxrwx 1 root root 27 Jan  1  1970 network.conf -> /etc/bluetooth/network.conf
```

I manually created a `/etc/bluetooth/input.conf` file filled with only `failure`, ran `systemctl restart bluetooth`, and looked at `journalctl -u bluetooth`, which contained an error proving the bluetoothd is actually processing the `input.conf` file.
```
Dec 07 21:37:05 catbag bluetoothd[569459]: profiles/input/manager.c:load_config_file() Parsing /nix/store/gk5nwc6ilvgl5da96xkfgffc460y1x6g-bluez-5.64/etc/bluetooth/input.conf failed: 
Key file contains line “failure” which is not a key-value pair, group, or comment
```

I then added the following to my `configuration.nix` file:
```
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    input = { General = { IdleTimeout = 1; }; };
  };
```

Which resulted a `/etc/bluetooth/input.conf` file with the contents:
```
[General]
IdleTimeout=1
```

After restarting the bluetooth daemon again, my input devices now go to sleep after one minute of inactivity.

**Result**

Everything works as expected. :+1: from me
