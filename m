From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 21 Jun 2024 18:29:03 +0000
Message-ID: <225743.c2183255343@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2183255343
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keeakita 

I'm sorry if I'm missing something obvious, but looks like your dsdt (if what you did paste in the previous comment, https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2179647935) and mine (in https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2143298896) are the same.

I have two co workers with the same hardware and different result. Both have the same `dsdt` as me, one is using wayland (and camera is working) and the other is using X (and camera is not working). The first do have the `All sensor registration completed` and the other have the `ipu own camera failed` messages in `dmesg`.

I just tried with wayland (sway) and same in `dmesg`.

The "huge" delay between the `psys probe minor: 0` message and the success or failure (`10s` in your case, `15` in my failure, `9s` for my collegue with success, still waiting for the timing for my collegue with failure).

I'm wondering. Either we have minor hardware differences (e.g. same XPS, but internally, intel may have done "minor" revision of the chip), or there is a service enabled/disabled or a module in our system which breaks for any reason the camera initialisation (the LONG `10+s`.).
