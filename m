From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmidecode: 3.2 -> 3.4
Date: Mon, 11 Jul 2022 12:43:01 +0000
Message-ID: <181036.c1180363626@nixpkgs.nixlore.dev>
In-Reply-To: <181036@nixpkgs.nixlore.dev>
References: <181036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181036#issuecomment-1180363626
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a pointer to the issues you're referring to? Happy to do more testing since I have an arm64 UEFI system.

It was:
```
$ nixpkgs-review pr --system aarch64-linux 181036

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/intj/.cache/nixpkgs-review/pr-181036/build.nix
error: a 'aarch64-linux' with features {} is required to build '/nix/store/6z1l4k6dvmql1y8jklvwm0a4i8ingy4i-builder.pl.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/181036

1 package marked as broken and skipped:
libvmi

35 packages failed to build:
appvm cloud-init collectd dmidecode docker-machine-kvm docker-machine-kvm2 edac-utils fusionInventory fwts gnome.gnome-boxes haskellPackages.libvirt-hs libguestfs libvirt libvirt-glib minikube minishift nixops_unstable perl532Packages.SysVirt perl534Packages.SysVirt python310Packages.guestfs python310Packages.libvirt python310Packages.py-dmidecode python39Packages.guestfs python39Packages.libvirt python39Packages.py-dmidecode rubyPackages.ruby-libvirt rubyPackages_3_0.ruby-libvirt rubyPackages_3_1.ruby-libvirt ssm-agent vagrant virt-manager virt-manager-qt virt-top virt-viewer virtlyst
```

I'll test on my Raspberry Pi too. It is just too slow. :-)
