From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: tianocore/edk2 (ovmf uefi) update breaks qemu/kvm vm's
Date: Thu, 21 Apr 2022 20:58:46 +0000
Message-ID: <164064.c1105753269@nixpkgs.nixlore.dev>
In-Reply-To: <164064@nixpkgs.nixlore.dev>
References: <164064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164064#issuecomment-1105753269
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so it looks like OVMF default (*not* OVMFFull... that one hangs 100% of the time) + new vms + minimal config + `<loader readonly="yes" type="pflash">/run/libvirt/nix-ovmf/OVMF_CODE.fd</loader>` does indeed work.  (Previously I had it set to `type="rom"` to work around some libvirt snapshot issue).

Here's my verbatim libvirt section with changes made to bring it as close to @putchar's config as possible:
```nix
{
  # virtualisation.virtualbox.host.enable = true;

  virtualisation.libvirtd = {
    enable = true;
    onBoot = "ignore";
    onShutdown = "shutdown";

    qemu = {
      ovmf = {
        enable = true;
        # package = pkgs.OVMFFull;
      };
      # runAsRoot = false;
      swtpm.enable = true;
      verbatimConfig = ''
        namespaces = []

        cgroup_device_acl = [
          "/dev/null", "/dev/full", "/dev/zero",
          "/dev/random", "/dev/urandom",
          "/dev/ptmx", "/dev/kvm", "/dev/kqemu",
          "/dev/rtc", "/dev/hpet", "/dev/net/tun",

          "/dev/input/by-id/uinput-kinesis",
          "/dev/input/by-id/uinput-m2k",
          "/dev/input/by-id/uinput-mm710"
        ]
      '';
    };
  };

  # users.users.qemu-libvirtd.extraGroups = [ "input" "audio" "jackaudio" ];
  users.users.lodi.extraGroups = [ #"qemu-libvirtd"
    ... ];
}
```
