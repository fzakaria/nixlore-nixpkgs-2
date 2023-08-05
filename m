From: "alex-nt" <alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wifi network connection is not started automatically by NetworkManager using linux kernels higher than version >6.1
Date: Sat, 05 Aug 2023 10:45:33 +0000
Message-ID: <227591.c1666469043@nixpkgs.nixlore.dev>
In-Reply-To: <227591@nixpkgs.nixlore.dev>
References: <227591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227591#issuecomment-1666469043
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had the same problem with the following config:
```nix 
  networking = {
    wireless = {
      enable = true;
      networks = {
        <ssid> = {
          psk = "<pass>";
        };
      };
    };
  };
```
Adding the following config solved the issue (on RPI Zero 2 W):
```nix
networking.interfaces.wlan0.useDHCP = true;
networking.wireless.interfaces = ["wlan0"];
```
