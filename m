From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluetooth_battery: init at 1.2.0
Date: Tue, 19 Jan 2021 11:08:52 +0000
Message-ID: <103023.r571136892@nixpkgs.nixlore.dev>
In-Reply-To: <103023@nixpkgs.nixlore.dev>
References: <103023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103023#pullrequestreview-571136892
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The software seems a bit rough around the edges, but generally seems to work.
```
$ ./results/bluetooth_battery/bin/bluetooth_battery 
Usage: bl_battery.py <BT_MAC_ADDRESS_1>[.PORT] ...
         Port number is optional
```
Easy enough. But what do they mean by a port? And where to I find the MAC of my bluetooth devices?
```
$ ./results/bluetooth_battery/bin/bluetooth_battery  --help
<blocks>
```
Fine, `bluetoothctl` has those. My headphones are connected and I'm listening to music. Let's see how this goes:
```
$ ./results/bluetooth_battery/bin/bluetooth_battery CC:98:8B:XX:XX:XX
CC:98:8B:XX:XX:XX is offline (111, 'Connection refused')
$ ./results/bluetooth_battery/bin/bluetooth_battery CC:98:8B:XX:XX:XX
Battery level for CC:98:8B:XX:XX:XX is 50%
```
So yeah, seems to work generally. I'd love me some upower integration here. Until then, let's use this. Thanks for packaging it up, @cheriimoya.

Reviewed-by: mweinelt <mweinelt@users.noreply.github.com>
