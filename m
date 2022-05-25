From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 25 May 2022 10:22:24 +0000
Message-ID: <162484.rc881486145@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc878771489@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc878771489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r881486145
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/config.nix b/nixos/modules/services/web-servers/keter/config.nix
> @@ -0,0 +1,87 @@
> [...]
> +  # any change to the systemd unit can cause brief windows of downtime
> +  # because nixos has to restart the unit.
> +  keter = {
> +    description = "keter app loader";
> +    script = ''
> +      set -xe
> +      mkdir -p ${incoming}
> +      { tail -F /opt/keter/log/keter/current.log -n 0 & ${keter}/bin/keter ${globalKeterConfigFile}; }

`/var/lib/keter` seems to be the consensus, on my current machine:
```
ckie@cookiemonster ~ -> ls /var/lib
AccountsService   alsa  cntr        cups      dnscrypt-proxy  lightdm       logrotate.status  misc            NetworkManager-fortisslvpn  private  tailscale
adguard-dnsproxy  cni   containers  dhclient  libvirt         lightdm-data  machines          NetworkManager  nixos                       systemd  udisks2
ckie@cookiemonster ~ -> ls /opt
"/opt": No such file or directory (os error 2)
```
