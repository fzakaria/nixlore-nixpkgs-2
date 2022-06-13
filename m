From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom_sta fails to build (again), this time on kernel 5.18
Date: Mon, 13 Jun 2022 08:38:47 +0000
Message-ID: <177480.c1153639633@nixpkgs.nixlore.dev>
In-Reply-To: <177480@nixpkgs.nixlore.dev>
References: <177480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177480#issuecomment-1153639633
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch Linux appears to have a new patch here: [https://github.com/archlinux/svntogit-community/tree/packages/broadcom-wl-dkms/trunk](https://github.com/archlinux/svntogit-community/tree/packages/broadcom-wl-dkms/trunk)

Attempting to apply it has failed for me. I tried this block:

```nix
  boot.extraModulePackages = [ (config.boot.kernelPackages.broadcom_sta.overrideAttrs (old: {
    patches = old.patches ++ [
      (builtins.fetchurl {
        url = "https://raw.githubusercontent.com/archlinux/svntogit-community/2e1fd240f9ce06f500feeaa3e4a9675e65e6b967/trunk/013-linux518.patch";
        sha256 = "sha256:1img0a0vqnkmq4c21aywq2ajyigzcfhbbpg1hw9nx7cbj9hf6d0l";
      })
    ];
  })) ];
```

Maybe someone who helped solve this the last time can comment? @X9VoiD @teto @SebastienWae
