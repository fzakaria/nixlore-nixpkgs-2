From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name>.ipv4.routes makes network-addresses-<name>.service fail on boot
Date: Mon, 28 Feb 2022 19:35:13 +0000
Message-ID: <162260.c1054594268@nixpkgs.nixlore.dev>
In-Reply-To: <162260@nixpkgs.nixlore.dev>
References: <162260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162260#issuecomment-1054594268
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I‘m able to reproduce this issue.
A workaround for me was to add a dependency for dhcpcd to the service.
```nix
systemd.services.network-addresses-ens192 = {
   after = [ "dhcpcd.service" ];
}
```
I guess there should be a better workaround  - haven’t found the time yet!
