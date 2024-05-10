From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Fri, 10 May 2024 11:37:03 +0000
Message-ID: <199024.c2104455914@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-2104455914
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because this is very old, and because I myself fell into some very wrong assumptions, I just want to point out that there are several setups that _will_ just work with reverse PRIME-setups out of the box, but only if you don't use the proprietary nvidia driver.

For instance, I can drive my Lenovo X1 Extreme Gen 5 with a Nvidia GA107M (Geforce RTX 3050 Ti Mobile) just fine, unplugging and re-plugging outputs as I wish, but ONLY with the stock kernel modules (nouveau, nvidiafb) and modesetting for X. With the proprietary driver and/or all sorts of `hardware.nvidia` config, I only get crashes.

This requires zero lines of nixos config as of nixos-unstable today, the defaults are all correct, so if you don't _need_ the proprietary driver, maybe you're like me and just didn't realize the world is sometimes a better place than expected. Try nuking everything :joy_cat:
