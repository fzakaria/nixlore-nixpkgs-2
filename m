From: "kylehendricks" <kylehendricks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux gasket kernel module for google coral tpu devices
Date: Tue, 18 Jul 2023 01:27:29 +0000
Message-ID: <244009.c1639137124@nixpkgs.nixlore.dev>
In-Reply-To: <244009@nixpkgs.nixlore.dev>
References: <244009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244009#issuecomment-1639137124
X-GitHub-Login: kylehendricks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this for a work-around:
```
boot.extraModulePackages = [                                                                                                                                            
    (config.boot.kernelPackages.callPackage (builtins.fetchurl {                                                                                                        
        url = "https://github.com/NixOS/nixpkgs/raw/eb0f101b8aa0b704e103164699350fd3914c298c/pkgs/os-specific/linux/gasket/default.nix";                                
        sha256 = "0hi6cnb36qqwnspb2r94pkw99zn7b22b7hxl70c6iwb0hcg7j0bz";                                                                                                
        }) {})                                                                                                                                                          
];
```
