From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openconnect: hardcoded paths in vpnc script makes resolvconf is always using the fallback
Date: Thu, 26 Nov 2020 21:33:28 +0000
Message-ID: <105020.c734484750@nixpkgs.nixlore.dev>
In-Reply-To: <105020@nixpkgs.nixlore.dev>
References: <105020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105020#issuecomment-734484750
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for finding this, I always thought this was a problem with the server I was connecting to, or with upstream. I don't think there's any better way to fix it than to patch it.

It might also be good idea to wrap the script with `coreutils`, `gawk`, `gnugrep` & `nettools` set in `PATH` so it can be used in a systemd service without having to explicitly add those.
