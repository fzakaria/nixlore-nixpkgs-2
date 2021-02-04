From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Docker on AWS EC2 breaks EC2 metadata route because of DHCP
Date: Thu, 04 Feb 2021 21:13:56 +0000
Message-ID: <109389.c773607565@nixpkgs.nixlore.dev>
In-Reply-To: <109389@nixpkgs.nixlore.dev>
References: <109389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109389#issuecomment-773607565
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had some luck with this hack around the problem:
```
  virtualisation.docker.extraOptions = "--bip 192.168.1.1/24";
  networking.dhcpcd.runHook = ''
      iface=$(${pkgs.iproute}/bin/ip route get 8.8.8.8 | ${pkgs.gnused}/bin/sed -n 's/.*dev \([^\ ]*\) src.*/\1/p')
      ${pkgs.iproute}/bin/ip r a 169.254.169.254/32 dev "$iface" || true
  '';
```
