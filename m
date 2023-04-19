From: "svalaskevicius" <svalaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Wed, 19 Apr 2023 08:45:35 +0000
Message-ID: <101864.c1514360289@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-1514360289
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Spaxly I am using the work done by the ppl in the above comments: https://github.com/svalaskevicius/nixpkgs/blob/master/pkgs/tools/networking/nordvpn/default.nix (possibly updated version)

afaik, the few steps missing are:
  1. set up `/var/lib/nordvpn` dir with data from the package
  2. auto create `/var/run/nordvpn` 
  3. maybe add nordvpn user group (I think I noticed a warning about it) or otherwise permission the created socket (I just chmod it every time)
  4. set up the firewall with the `-A nixos-fw-rpfilter -p udp -m udp --sport 51820 -j RETURN` rule
  
Unfortunately, I don't think I have enough time currently to figure out how to do all that in the nixpkg - help would be appreciated! :)
