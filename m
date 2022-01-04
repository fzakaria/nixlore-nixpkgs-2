From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sssctl` can't find the `memberof` module
Date: Tue, 04 Jan 2022 15:45:18 +0000
Message-ID: <151597.c1004920272@nixpkgs.nixlore.dev>
In-Reply-To: <151597@nixpkgs.nixlore.dev>
References: <151597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151597#issuecomment-1004920272
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally getting around to putting this into a module.
https://github.com/buckley310/nixos-config/blob/b2c86c29198eee78c2465d37d3aeed85daead561/modules/ad-domain.nix
(I will probably update it ongoing, but linking to the exact commit for posterity)
It installs samba, but just for joining the domain. This module doesn't use winbind. After joining, samba is basically not used. I know there's a domain-join workflow other than this, (for instance realmd does not require samba), but this works and I haven't researched it much at this point.

Also suggested:
```
services.timesyncd.servers = [ "whatever" ];
users.mutableUsers = false;
security.sudo.extraRules = [{
    commands = [{ command = "ALL"; }];
    groups = [ "domain\\ admins" ];
}];
services.openssh.extraConfig = ''
    AllowGroups "domain admins"
'';
```
