From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-wl-dkms
Date: Sun, 29 Jan 2023 09:05:07 +0000
Message-ID: <155642.c1407604763@nixpkgs.nixlore.dev>
In-Reply-To: <155642@nixpkgs.nixlore.dev>
References: <155642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155642#issuecomment-1407604763
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @n8henrie 

I was having the same message spammed as well. I switched from wpa_supplicant to network manager and now it seems to work. 

```nix
{
boot = {
    kernelModules = [ "kvm-intel" "wl" ];
    extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
};

networking.wireless.enable = false;
networking.networkmanager.enable = true;
}
```

I'm not entirely sure why this worked for me, since networkmanager uses wpa_supplicant under the hood. Also, I think it started working when I toggled 'flight mode' in Gnome.

Hopefully this helps!
