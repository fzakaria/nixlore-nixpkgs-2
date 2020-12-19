From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.1 -> 247.2
Date: Sat, 19 Dec 2020 00:15:02 +0000
Message-ID: <107067.c748384147@nixpkgs.nixlore.dev>
In-Reply-To: <107067@nixpkgs.nixlore.dev>
References: <107067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107067#issuecomment-748384147
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there were changes related to resolved in 247.2 I would not dismiss it that quickly, but I can not reproduce the problem with a VM:

vm.nix:
```
{ pkgs, modulesPath, ... }:

{
  imports = [
    (modulesPath + "/virtualisation/qemu-vm.nix")
  ];

  services.resolved.enable = true;

  environment.systemPackages = with pkgs; [ dnsutils ];

  users.users.pbb = {
    isNormalUser = true;
    initialPassword = "hunter2";
    extraGroups = [ "wheel" ];
  };
}
```

Test with 247.1:

```
$ git checkout 91b8237b4839ca2e43c11ff3cc28606692748fff~1
$ nix build -f nixos -I nixos-config=vm.nix -I nixpkgs=$PWD config.system.build.vm
$ result/bin/run-nixos-vm
```

Result:

![screenshot1](https://user-images.githubusercontent.com/3250809/102674377-15b4c380-4196-11eb-8643-f94f261a4a7e.png)


Test with 247.2:

```
$ git checkout 91b8237b4839ca2e43c11ff3cc28606692748fff
$ nix build -f nixos -I nixos-config=vm.nix -I nixpkgs=$PWD config.system.build.vm
$ result/bin/run-nixos-vm
```

Result:

![screenshot1](https://user-images.githubusercontent.com/3250809/102674761-5e20b100-4197-11eb-8df7-06e9d52c94c0.png)

As you can see both versions worked. I tried deleting the state (nixos.qcow2) in between, or upgrading the state from 247.1 to 247.2 without changes to the result. Only once when I closed the qemu window very quickly after starting the VM, resolved failed to start on the next boot (as in the service failed and a big red status entry was shown at startup), but after another restart it worked again.
