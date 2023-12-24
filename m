From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless podman/slirp4netns sandbox blocks dns
Date: Sun, 24 Dec 2023 15:22:38 +0000
Message-ID: <231191.c1868540857@nixpkgs.nixlore.dev>
In-Reply-To: <231191@nixpkgs.nixlore.dev>
References: <231191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231191#issuecomment-1868540857
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has been a merged PR in slirp4netns, which added support for escaping `resolv.conf` symlinks: https://github.com/rootless-containers/slirp4netns/pull/318. The problem is that they only checked the final resolved path of `/etc/resolv.conf`. However in our case it's more complicated. You can see my comment at https://github.com/rootless-containers/slirp4netns/issues/333 for a detailed explanation.
