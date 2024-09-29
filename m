From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev gets stuck after reload not initializing devices
Date: Sun, 29 Sep 2024 20:51:51 +0000
Message-ID: <182449.c2381598838@nixpkgs.nixlore.dev>
In-Reply-To: <182449@nixpkgs.nixlore.dev>
References: <182449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182449#issuecomment-2381598838
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is most likely an upstream issue. I put `systemd.services.systemd-udevd.restartIfChanged = false;` which worked around the issue for me as not restarting udev means it doesn't need to reinitialize devices.
