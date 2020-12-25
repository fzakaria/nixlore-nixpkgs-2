From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS broke for most programs after recent update on the nixos-unstable channel
Date: Fri, 25 Dec 2020 06:55:34 +0000
Message-ID: <107537.c751190358@nixpkgs.nixlore.dev>
In-Reply-To: <107537@nixpkgs.nixlore.dev>
References: <107537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107537#issuecomment-751190358
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added the following to my `configuration.nix`:

```nix
{ config, pkgs, lib, ...}:
{
#...

  # 2020-12-25 Bug in systemd-resolved, workaround:
  systemd.services.systemd-resolved.environment = with lib; {
    LD_LIBRARY_PATH = "${getLib pkgs.libidn2}/lib";
  };

}
```

and I can confirm systemd-resolved works again.

Now, how do you get to rebuild your system if like @poscat0x04 you don't have a working system to rollback to? I did (as root):

```sh
systemctl stop systemd-resolved.service
echo "nameserver 1.1.1.1" > /etc/resolv.conf
nixos-rebuild test
```

to force using that file in order to be able to run `nixos-rebuild`.
