From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOs: Can't connect to a WEP network: failure to add network: invalid message format
Date: Fri, 29 Jul 2022 13:12:13 +0000
Message-ID: <177501.c1199269895@nixpkgs.nixlore.dev>
In-Reply-To: <177501@nixpkgs.nixlore.dev>
References: <177501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177501#issuecomment-1199269895
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people interested I can confirm that the following solved my issues:
```
  nixpkgs.overlays = [
    (self: super: {
      wpa_supplicant = super.wpa_supplicant.overrideAttrs (oldAttrs: rec {
        extraConfig = oldAttrs.extraConfig + ''
	  CONFIG_WEP=y
	'';
      });
    })
  ];
```
