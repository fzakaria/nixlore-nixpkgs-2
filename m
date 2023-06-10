From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev gets stuck after reload not initializing devices
Date: Sat, 10 Jun 2023 00:07:06 +0000
Message-ID: <182449.c1585296876@nixpkgs.nixlore.dev>
In-Reply-To: <182449@nixpkgs.nixlore.dev>
References: <182449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182449#issuecomment-1585296876
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, it's `/sys/class/net/vboxnet0` and not `/sys/class/net/wg0`. It's been happening consistently for over a year.

The workaround in https://github.com/NixOS/nixpkgs/issues/195777#issuecomment-1324378856 fixes the lack of initialization. However, the value of `USEC_INITIALIZED` is quite high, so it looks like the kernel thinks the device has been initialized all along.
