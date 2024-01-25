From: "JustinLex" <JustinLex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless podman/slirp4netns sandbox blocks dns
Date: Thu, 25 Jan 2024 16:58:14 +0000
Message-ID: <231191.c1910614702@nixpkgs.nixlore.dev>
In-Reply-To: <231191@nixpkgs.nixlore.dev>
References: <231191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231191#issuecomment-1910614702
X-GitHub-Login: JustinLex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered this on rootless docker + systemd-resolved too.

Docker logs correctly noted `detected 127.0.0.53 nameserver, assuming systemd-resolved, so using resolv.conf: /run/systemd/resolve/resolv.conf`, but the sandbox was breaking Docker's 10.0.2.3 nameserver.

The `environment.etc."resolv.conf".mode` workaround worked for me, thanks!
