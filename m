From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Sun, 10 Jan 2021 02:24:10 +0000
Message-ID: <97883.c757401387@nixpkgs.nixlore.dev>
In-Reply-To: <97883@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-757401387
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu what do you mean network doesn't work?
I'm asking, because I have the weirdest problem related to the network.
On nixos configuration.nix I've got  `networking.firewall.allowPing = true;` (anyway the default is true)
but the raspberry pi doesn't respond to ping, so undectectable by nmap. I can ssh into it fine, but for some reason, ping doesn't work.
Not only that, but I've tried enabling

```
services = {
    avahi = {
      enable = true;
      publish = {
        enable = true;
        addresses = true;
        workstation = true;
      };
};
```
To no avail.
My raspberry pi is connected over ethernet cable, I haven't tried connecting to wifi.
