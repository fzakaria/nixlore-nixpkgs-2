From: "freelock" <freelock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Docker on AWS EC2 breaks EC2 metadata route because of DHCP
Date: Mon, 23 Sep 2024 03:22:59 +0000
Message-ID: <109389.c2367166698@nixpkgs.nixlore.dev>
In-Reply-To: <109389@nixpkgs.nixlore.dev>
References: <109389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109389#issuecomment-2367166698
X-GitHub-Login: freelock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found this issue after coming to this diagnosis, posted to discourse - https://discourse.nixos.org/t/ec2-metadata-not-available-in-runcommand/14597/7 . 

Is there any downside to the workaround above?

```nix
{
  networking.dhcpcd.denyInterfaces = [ "veth*" ];
}
```
... or is `networking.useNetworkd` the better way to go?
