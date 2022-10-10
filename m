From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installation-cd: Build Graphical ISOs for aarch64
Date: Mon, 10 Oct 2022 07:22:02 +0000
Message-ID: <188619.c1272882370@nixpkgs.nixlore.dev>
In-Reply-To: <188619@nixpkgs.nixlore.dev>
References: <188619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188619#issuecomment-1272882370
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I was able to build a gnome image for aarch64 using
```
$ docker run -it --platform linux/arm64 nixos/nix
$ git clone https://github.com/NixOS/nixpkgs.git --depth 1

# fetch and check out the latest release tag
# apply changes to `https://github.com/NixOS/nixpkgs/compare/master...Thra11:nixpkgs:aarch64-graphical-iso` from https://github.com/NixOS/nixpkgs/compare/master...Thra11:nixpkgs:aarch64-graphical-iso

$ nix-build -A config.system.build.isoImage -I nixos-config=modules/installer/cd-dvd/installation-cd-graphical-gnome.nix default.nix
```
From there, I was able to run the live image using Mac OS virtualization (i.e. https://developer.apple.com/documentation/virtualization/running_gui_linux_in_a_virtual_machine_on_a_mac)

https://user-images.githubusercontent.com/1097794/194815755-03a000d7-e410-40c4-bdb0-a39511263680.png

The one curious thing is that I don't think I see the installer auto-launching, which I _think_ it does for `amd64`.
