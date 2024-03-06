From: "ccorkeryatomic" <ccorkeryatomic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia: fabricmanager shouldn't conflict with persistenced
Date: Wed, 06 Mar 2024 06:12:00 +0000
Message-ID: <259887.c1980156231@nixpkgs.nixlore.dev>
In-Reply-To: <259887@nixpkgs.nixlore.dev>
References: <259887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259887#issuecomment-1980156231
X-GitHub-Login: ccorkeryatomic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aschleck What was your workaround, if you don't mind me asking?

@zxexz, it was updated to:
```  
nvidiaDriver = (
    config.boot.kernelPackages.nvidiaPackages.mkDriver rec {
      version = "535.104.05";
      url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
      fabricmanagerSha256 = "sha256-1xyLtpuQQh2Odhk3te1Lm26B7K5YH3q8/Z4fw1FIh5E=";
      sha256_64bit = "sha256-L51gnR2ncL7udXY2Y1xG5+2CU63oh7h8elSC4z/L7ck=";

      useFabricmanager = true;
      usePersistenced = false;
      useSettings = false;
    }) // {
      persistenced = pkgs.callPackage (
        import "${<nixpkgs>}/pkgs/os-specific/linux/nvidia-x11/persistenced.nix"
        nvidiaDriver
        "sha256-uqT++w0gZRNbzyqbvP3GBqgb4g18r6VM3O8AMEfM7GU="
      ) { };
    };
```
