From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binfmt armv7 not working on aarch64 linux on Apple M1 CPU
Date: Fri, 28 Oct 2022 23:22:41 +0000
Message-ID: <171297.c1295635827@nixpkgs.nixlore.dev>
In-Reply-To: <171297@nixpkgs.nixlore.dev>
References: <171297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171297#issuecomment-1295635827
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further testing, it looks like my issue is fixed by restarting `systemd-binfmt.service`. I had added `armv7l-linux` to `boot.binfmt.emulatedSystems` and then ran `nixos-rebuild test`, but it didn't fully take effect until restarting the service.
