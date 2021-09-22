From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [wpa_supplicant] Missing dbus dependency in service file...?
Date: Wed, 22 Sep 2021 08:36:58 +0000
Message-ID: <138900.c924709720@nixpkgs.nixlore.dev>
In-Reply-To: <138900@nixpkgs.nixlore.dev>
References: <138900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138900#issuecomment-924709720
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How many wireless interfaces have you configured? If you specify two or more, an equal number of services is started and dbus can't handle that. To put simple:

1. `interfaces = []`:
a single `wpa_supplicant` that binds to the first available interface. `dbusControlled = true` by default

2. `interfaces = [ "wlan0" ]`:
a single `wpa_supplicant` that binds to `wlan0`,  `dbusControlled = true` by default

3. `interfaces = [ "wlan0" "wlan1" ]`:
two independent `wpa_supplicant`, implies `dbusControlled = false`

4. etc
