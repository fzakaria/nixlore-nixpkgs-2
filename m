From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos manual: missing warning about firmware
Date: Fri, 11 Mar 2022 15:28:39 +0000
Message-ID: <163586.c1065218688@nixpkgs.nixlore.dev>
In-Reply-To: <163586@nixpkgs.nixlore.dev>
References: <163586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163586#issuecomment-1065218688
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weird, the `not-detected.nix`(which enables nonfree firmware) should be added to imports when not in a virtual machine
snippet from `nixos-generate-config.pl`
```perl
# Provide firmware for devices that are not detected by this script,
# unless we're in a VM/container.
push @imports, "(modulesPath + \"/installer/scan/not-detected.nix\")"
    if $virt eq "none";
```
and none of the other virtualization options have been added
```perl
my $virt = `@detectvirt@`;
chomp $virt;


# Check if we're a VirtualBox guest.  If so, enable the guest
# additions.
if ($virt eq "oracle") {
    push @attrs, "virtualisation.virtualbox.guest.enable = true;"
}


# Likewise for QEMU.
if ($virt eq "qemu" || $virt eq "kvm" || $virt eq "bochs") {
    push @imports, "(modulesPath + \"/profiles/qemu-guest.nix\")";
}

# Also for Hyper-V.
if ($virt eq "microsoft") {
    push @attrs, "virtualisation.hypervGuest.enable = true;"
}


# Pull in NixOS configuration for containers.
if ($virt eq "systemd-nspawn") {
    push @attrs, "boot.isContainer = true;";
```

the command used to detect virtualization is `systemd-detect-virt`


please send the output of `nixos-generate-config  --show-hardware-config`
