From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ISW drivers for fan and power control in MSI laptops
Date: Sun, 11 Jul 2021 17:24:00 +0000
Message-ID: <129954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129954
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Setting battery charging limit in MSI laptops is unsupported by the TLP framework. But this project https://github.com/YoyPa/isw reverse-engineered where the configuration is stored by the corresponding tool running on Windows.
I'd like to for this to be integrated in nixpkgs (and I'm interested in doing that myself given some guidance).

I see that here https://github.com/YoyPa/isw/tree/master/etc the repo proposes some configuration files to be stored in `etc`, enabling the `ec_sys` module, the options `options ec_sys write_support=1` and a description of the configurations.
I wonder if the same effect can be achieved in nixos with:
```
boot.kernelModules = [ "ec_sys" ];
boot.extraModprobeConfig = "options ec_sys write_support=1";
```
but I'm unsure what's the form that those files should have.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129954
