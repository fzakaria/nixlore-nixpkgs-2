From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD is not using nftables
Date: Sun, 17 Dec 2023 15:19:21 +0000
Message-ID: <163565.c1859200085@nixpkgs.nixlore.dev>
In-Reply-To: <163565@nixpkgs.nixlore.dev>
References: <163565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163565#issuecomment-1859200085
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what i did to make dhcp work is add all the lxd interfaces to `networking.firewall.trustedInterfaces` . this is safe since lxd will add it's own firewall rules for those anyways.

Maybe increasing the priority of the nftables chains by one so nixos's firewall rules come after lxd's might solve that issue
