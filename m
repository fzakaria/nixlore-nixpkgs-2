From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant complains of missing `bluetoothctl`
Date: Mon, 19 Jun 2023 21:56:17 +0000
Message-ID: <211879.c1597803931@nixpkgs.nixlore.dev>
In-Reply-To: <211879@nixpkgs.nixlore.dev>
References: <211879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211879#issuecomment-1597803931
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have `hardware.bluetooth.enable` turned on, and Home Assistant is still complaining that it can't determine the BlueZ version.

`hardware.bluetooth.enable` adds bluez to the environment packages, but it's unclear to me if Home Assistant runs in a context that gives it access to the system-installed packages. I'm not particularly familiar with systemd services, but I know the macOS equivalent, launchd agents/services, do not run any sort of shell initialization and therefore only have the default PATH available (e.g. `/usr/bin:/bin`) unless otherwise configured. So I'm wondering if Home Assistant needs to add bluez to its PATH manually when the bluetooth module is enabled.
