From: "bgohla" <bgohla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos manual: missing warning about firmware
Date: Thu, 10 Mar 2022 17:52:00 +0000
Message-ID: <163586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163586
X-GitHub-Login: bgohla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I followed the instructions in the installation section of the NixOs manual to install using the lustration method. I ended up with a bootable system, but no network access. This turned out to be due to missing firmware for my wifi card.

After some trial and error I was able to figure out that adding
```
  hardware.enableRedistributableFirmware = true;
```
to the generated `/etc/nixos/configuration.nix` is crucial for making the firmware drivers available for loading.

I would submit a PR myself, but I am unsure which section it should be in, i.e., <https://nixos.org/manual/nixos/stable/index.html#sec-installing-from-other-distro> or further up.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163586
