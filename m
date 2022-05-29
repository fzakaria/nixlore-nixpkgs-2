From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Bluetooth not working (seems to be a bluez issue)
Date: Sun, 29 May 2022 03:21:02 +0000
Message-ID: <170573.c1140369190@nixpkgs.nixlore.dev>
In-Reply-To: <170573@nixpkgs.nixlore.dev>
References: <170573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170573#issuecomment-1140369190
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://nixos.wiki/wiki/Impermanence, bind-mount solves my issues:

```````Nix
  environment.persistence."/persistent" = {
    directories = [ "/var/lib/bluetooth" ];
  };
```````
