From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Mon, 19 Jul 2021 20:45:27 +0000
Message-ID: <108598.c882847374@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-882847374
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ashe just to make sure it's not a similar issue to #126428/#126435, could you try and see if the issues persist with this in your config?

``` nix
environment.systemPackages = with pkgs; [
  (steam.override {
    extraProfile = ''
      unset VK_ICD_FILENAMES
      export VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/radeon_icd.x86_64.json:/usr/share/vulkan/icd.d/radeon_icd.i686.json:${pkgs.amdvlk}/share/vulkan/icd.d/amd_icd64.json:${pkgs.driversi686Linux.amdvlk}/share/vulkan/icd.d/amd_icd32.json
    '';
  })
];
```

(if you have steam installed through your home-manager config or something, just put the override there).
What this config does is set `VK_ICD_FILENAMES` to the amd-specific ICD files.
I think that your issues may be caused by DXVK not being able to find the proper ICD files, and thus DX11 games error out, especially if the fallback lavapipe implementation is selected, as this is slow even if games manage to run on it.
note that #126435 should fix this, so if the above config works, I'd appreciate you testing if that PR also works, if possible.
