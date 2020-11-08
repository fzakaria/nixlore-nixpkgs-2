From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth headset not working: Sap driver initialization failed.
Date: Sun, 08 Nov 2020 22:57:47 +0000
Message-ID: <103161.c723678490@nixpkgs.nixlore.dev>
In-Reply-To: <103161@nixpkgs.nixlore.dev>
References: <103161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103161#issuecomment-723678490
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @rnhmjoj who worked on Bluetooth recently.

Sorry, I don't think I can help you much: I did work on the bluetooth module but my bluetooth stack knowledge is near 0. 

> I'm expriencing regression in bluetooth support for pulseaudio (and bluetooth in general).

It's not clear to me what the problem is, exactly. Is the bluetooth audio output not working? Is the bluethooth service failing or can't pair the devices?

From the log you posted I don't see anything wrong:

```
Nov 08 20:59:11 nixos-mainframe bluetoothd[1157]: Sap driver initialization failed.
```
From a quick search, it appears to be a simple warning and not a fatal error. Unless you want to connect a SIM card remotely, it should be of no concern.

```
Nov 08 20:59:33 nixos-mainframe bluetoothd[1157]: 00:1B:66:C0:F6:98: error updating services: Host is down (112)
```
This is an actual error, but only tells a device disconnected.

You're saying this is a regression but did not mention updating your system/changing configuration. When did this start? In any case, bluez was last updated in March, so it can be ruled out if this only started recently. On the other hand, pulseaudio-ctl has been updated a few days ago.
