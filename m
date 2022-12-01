From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Thu, 01 Dec 2022 20:32:09 +0000
Message-ID: <165188.c1334411662@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1334411662
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am attempting to use Reverse Prime on my Razer Blade 15 Advanced (early 2020 model). [I have outlined what I have done to get it working on the NixOS Discourse](https://discourse.nixos.org/t/razer-blade-15-nvidia-integrated-graphics-on-nixos-issues/23576/5?u=heywoodlh) but will also post here to increase visibility:

I got Reverse Prime working by first adding the fork with Reverse Prime as a channel with the following command:

```
sudo nix-channel --add https://github.com/GoogleBot42/nixpkgs/archive/refs/heads/master.tar.gz nvidia-reverse-prime
```

And then I used the following config:

https://github.com/heywoodlh/nixos-configs/blob/e840c533f94e58dc93a641ba2e04921e2d8a656c/workstation/razer-blade-15.nix

This results in my laptop display working properly and external displays (connected to the Nvidia GPU) sort of working. The displays only work if I do not have them connected on boot and if I connect them when I'm on the GDM login screen. If I connect them during boot or after I have logged into GNOME, then my X server crashes. 

After I login to GNOME, my external display is black and I have to run the following commands to mirror my laptop display:

```
xrandr --setprovideroutputsource NVIDIA-G0 modesetting && \
xrandr --auto && \
xrandr --fb 4480x1440 --output eDP-1 --mode 1920x1200 --pos 2560x0
```

I would appreciate any additional suggestions on how to make my Reverse Prime setup more stable and crash less (if that's possible).
