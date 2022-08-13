From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Udev keyboard remapping: ExtraHwdb does not work anymore?
Date: Sat, 13 Aug 2022 20:50:35 +0000
Message-ID: <182966.c1214220792@nixpkgs.nixlore.dev>
In-Reply-To: <182966@nixpkgs.nixlore.dev>
References: <182966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182966#issuecomment-1214220792
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora, well apparently you either need to reboot the machine or re-plug the device, or find which input event corresponds to your keyboard (using `udevadm info`) and trigger configuration change with `sudo udevadm trigger /dev/input/eventXXX`

My guess why the test failed is that keyboard name doesn't match `evdev:name:AT Translated Set 2 keyboard:*`.
