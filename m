From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `config.boot.kernelPackages` seemingly ignores nvidia driver override attempts
Date: Wed, 08 Sep 2021 03:04:05 +0000
Message-ID: <128895.c914869187@nixpkgs.nixlore.dev>
In-Reply-To: <128895@nixpkgs.nixlore.dev>
References: <128895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128895#issuecomment-914869187
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
     (self: super: {
        linuxPackages_zen = super.linuxPackages_zen.extend (lpself: lpsuper: {
          zenpower = lpsuper.callPackage /home/artturin/nixgits/my-nixpkgs/pkgs/os-specific/linux/zenpower { };
        });
      })

```

```nix
boot.extraModulePackages = with config.boot.kernelPackages; [ zenpower ]; 
boot.kernelPackages = pkgs.linuxPackages_zen;
```
Not sure if this is helpful but this is how I used a overlay to override zenpower
