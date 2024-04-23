From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rootless podman/slirp4netns sandbox blocks dns
Date: Tue, 23 Apr 2024 06:09:18 +0000
Message-ID: <231191.c2071480284@nixpkgs.nixlore.dev>
In-Reply-To: <231191@nixpkgs.nixlore.dev>
References: <231191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231191#issuecomment-2071480284
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone having the same issue: Appears podman 4 -> 5 switched from slirp4netns to pasta by default which breaks it for me as pasta uses the ipv6leak interface instead of tun0 - will look further into pasta-config but for now this solves my issues: https://github.com/containers/podman/issues/22044#issuecomment-2009255504

Solution to my issue with new default `pasta`-network: https://github.com/containers/podman/issues/22320#issuecomment-2072368902
