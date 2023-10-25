From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: losing network after "big" nixos-rebuild switch
Date: Wed, 25 Oct 2023 20:44:56 +0000
Message-ID: <198267.c1780026553@nixpkgs.nixlore.dev>
In-Reply-To: <198267@nixpkgs.nixlore.dev>
References: <198267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198267#issuecomment-1780026553
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further testing, this does not work reliably; to actually get it to work you sometimes need to `dhcpcd -n br0` after the rebuild.

~~Explicitly telling it to enable dhcp on the interface (not just listing it as the man page says) *seems to* work, so far:~~
```
networking.dhcpcd.extraConfig = ''
       interface br0
       dhcp
       dhcp6
       ipv4
       ipv6

'';
```

~~Along with making sure that dhcpcd doesn't start until after br0 is created:~~
```
  systemd.services.dhcpcd.after = [ "br0-netdev.service" ];
```

~~but we'll see if that remains working long-term.~~

Update: I've been doing a lot of big updates, which means lots of testing this, which means I can now say this doesn't work reliably either.

Explicitly telling dhcpcd about the bridge with `dhcpcd -n br0` doesn't work either. `systemctl restart network-setup` still does, though.
