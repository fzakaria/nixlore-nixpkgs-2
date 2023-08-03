From: "usmcamp0811" <usmcamp0811@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia not reliable on Laptop
Date: Thu, 03 Aug 2023 20:51:52 +0000
Message-ID: <247028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247028
X-GitHub-Login: usmcamp0811
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am trying to get Nvidia to work on my Thinkpad P1 (Gen 4) and it does not seem to reliably enable my GPU. If I boot one time, the GPU might be working but the next time it is not. My gauge for if the GPU is working is the `nvidia-smi` command.
Just had this really bizarre thing happen where the current login that I am on right now had both states happen.
```
╭─mcamp on butler in ~
╰─ nvidia-smi
No devices were found
╭─mcamp on butler in ~
╰─ l      
drwx------ mcamp ldap_user 4.0 KB Thu Aug  3 15:19:16 2023  .
drwxr-xr-x root  root      4.0 KB Wed Aug  2 18:45:56 2023  ..
drwxr-xr-x mcamp ldap_user 4.0 KB Thu Aug  3 07:22:05 2023  .cache
drwxr-xr-x mcamp ldap_user 4.0 KB Mon Jul 31 20:50:42 2023  .compose-cache
drwxr-xr-x mcamp ldap_user 4.0 KB Wed Aug  2 16:42:58 2023  .config
drwxr-xr-x mcamp ldap_user 4.0 KB Mon Jul 31 20:55:05 2023  .local
drwxr-xr-x mcamp ldap_user 4.0 KB Tue Aug  1 21:53:57 2023  .nix-defexpr
lrwxrwxrwx mcamp ldap_user  45 B  Tue Aug  1 21:53:57 2023  .nix-profile ⇒ /home/mcamp/.local/state/nix/profiles/profile
drwx------ mcamp ldap_user 4.0 KB Tue Aug  1 13:50:41 2023  .pki
drwx------ mcamp ldap_user 4.0 KB Tue Aug  1 17:56:59 2023  .ssh
drwxr-xr-x mcamp ldap_user 4.0 KB Tue Aug  1 14:01:23 2023  code
.rw------- mcamp ldap_user 293 B  Thu Aug  3 13:02:55 2023  .bash_history
.rw-r--r-- mcamp ldap_user  58 B  Tue Aug  1 20:20:15 2023  .gitconfig
.rw-r--r-- mcamp ldap_user  81 B  Wed Aug  2 15:43:48 2023  .nix-channels
.rw-r--r-- mcamp ldap_user 1.1 KB Tue Aug  1 19:21:19 2023  .nvimlog
.rw-r--r-- mcamp ldap_user  47 B  Wed Aug  2 17:51:38 2023  .rangerdir
.rw------- mcamp ldap_user   0 B  Wed Aug  2 20:29:59 2023  .Xauthority
.rw------- mcamp ldap_user   0 B  Wed Aug  2 19:19:22 2023  .xsession-errors
.rw------- mcamp ldap_user   0 B  Wed Aug  2 15:54:42 2023  .xsession-errors.old
.rw-r--r-- mcamp ldap_user  62 KB Thu Aug  3 07:23:12 2023  .zcompdump
.rw-r--r-- mcamp ldap_user  63 KB Thu Aug  3 07:23:12 2023  .zcompdump-butler-5.9
.r--r--r-- mcamp ldap_user 138 KB Thu Aug  3 07:23:12 2023  .zcompdump-butler-5.9.zwc
.rw------- mcamp ldap_user 624 B  Mon Jul 31 20:56:43 2023  .zsh_history
.rw-r--r-- mcamp ldap_user 1.3 KB Mon Jul 31 21:00:12 2023  .zshrc
╭─mcamp on butler in ~
╰─ nvidia-smi
Thu Aug  3 15:19:56 2023       
+---------------------------------------------------------------------------------------+
| NVIDIA-SMI 530.41.03              Driver Version: 530.41.03    CUDA Version: 12.1     |
|-----------------------------------------+----------------------+----------------------+
| GPU  Name                  Persistence-M| Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp  Perf            Pwr:Usage/Cap|         Memory-Usage | GPU-Util  Compute M. |
|                                         |                      |               MIG M. |
|=========================================+======================+======================|
|   0  NVIDIA GeForce RTX 3070 L...    Off| 00000000:01:00.0 Off |                  N/A |
| N/A   52C    P0               34W /  N/A|      0MiB /  8192MiB |      0%      Default |
|                                         |                      |                  N/A |
+-----------------------------------------+----------------------+----------------------+
                                                                                         
+---------------------------------------------------------------------------------------+
| Processes:                                                                            |
|  GPU   GI   CI        PID   Type   Process name                            GPU Memory |
|        ID   ID                                                             Usage      |
|=======================================================================================|
|  No running processes found                                                           |
+---------------------------------------------------------------------------------------+
╭─mcamp on butler in ~
╰─           
```
All the above commands were done within a minute or so of one another.

`nvidia-persistenced` is running but is showing the below warning/error that it can't open the GPU.
```
╭─mcamp on butler in ~
╰─ status nvidia-persistenced.service
[sudo] password for mcamp: 
● nvidia-persistenced.service - NVIDIA Persistence Daemon
     Loaded: loaded (/etc/systemd/system/nvidia-persistenced.service; enabled; preset: enabled)
     Active: active (running) since Thu 2023-08-03 15:33:02 CDT; 10min ago
    Process: 4243 ExecStart=/nix/store/kd0hsh948ghq8yjr8sk0lyqf17sgw9hb-nvidia-persistenced-530.41.03/bin/nvidia-persistenced --verbose (code=exited, status=0/SUCCESS)
   Main PID: 4244 (nvidia-persiste)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 1 (limit: 38141)
     Memory: 452.0K
        CPU: 820ms
     CGroup: /system.slice/nvidia-persistenced.service
             └─4244 /nix/store/kd0hsh948ghq8yjr8sk0lyqf17sgw9hb-nvidia-persistenced-530.41.03/bin/nvidia-persistenced --verbose

Aug 03 15:33:00 butler systemd[1]: Starting NVIDIA Persistence Daemon...
Aug 03 15:33:00 butler nvidia-persistenced[4244]: Verbose syslog connection opened
Aug 03 15:33:00 butler nvidia-persistenced[4244]: Started (4244)
Aug 03 15:33:00 butler nvidia-persistenced[4244]: device 0000:01:00.0 - registered
Aug 03 15:33:02 butler nvidia-persistenced[4244]: device 0000:01:00.0 - failed to open.
Aug 03 15:33:02 butler nvidia-persistenced[4244]: Local RPC services initialized
Aug 03 15:33:02 butler systemd[1]: Started NVIDIA Persistence Daemon.
╭─mcamp on butler in ~
╰─ 
```
This is a fresh install (done 2 days ago). The GPU worked fine in Arch, so its fairly unlikely its my hardware.

My entire config is [here](https://gitlab.com/usmcamp0811/dotfiles/-/tree/butler?ref_type=heads).

Nvidia Config:
```nix
{ options, config, pkgs, lib, ... }:

with lib;
let
  cfg = config.campground.hardware.nvidia;
  nvidia-offload = pkgs.writeShellScriptBin "nvidia-offload" ''
    export __NV_PRIME_RENDER_OFFLOAD=1
    export __NV_PRIME_RENDER_OFFLOAD_PROVIDER=NVIDIA-G0
    export __GLX_VENDOR_LIBRARY_NAME=nvidia
    export __VK_LAYER_NV_optimus=NVIDIA_only
    exec -a "$0" "$@"
  '';
in
{
  options.campground.hardware.nvidia = with types; {
    enable = mkEnableOption "Nvidia support";
  };

  config = mkIf cfg.enable {
    services.xserver.enable = true;
    services.xserver.videoDrivers = [ "nvidia" ];
    # services.xserver.videoDrivers = [ "nvidia" "modesetting" ];
    # boot.kernelParams = [ "i915.force_probe=46a6" ];
    boot.initrd.systemd.enable = true; # this seemed to be the secret to nvidia-prime working... I think
    hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable;
    hardware.nvidia.nvidiaPersistenced = true;
    hardware.nvidia.modesetting.enable = true;


    hardware.nvidia.prime = {
      offload.enable = true;
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };

    # List packages installed in system profile. To search, run:
    # $ nix search wget
    environment.systemPackages = with pkgs; [
      wget
      pciutils
      nvidia-offload
    ];
  };
}

```
### Notify maintainers

@getchoo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
╭─mcamp on butler in ~/code/dotfiles on butler✔️
╰─🚧 nix-shell -p nix-info --run "nix-info -m"
error:
       … <borked>

         at «none»:0: (source not available)

       … while evaluating a branch condition

         at /nix/store/j30ahz6pipp5wypar2f117l4f4fsjjvr-source/pkgs/stdenv/booter.nix:99:7:

           98|     thisStage =
           99|       if args.__raw or false
             |       ^
          100|       then args'

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: cannot open connection to remote store 'daemon': error: reading from file: Connection reset by peer
```
**EDIT:** After reboot to fix the above borked msg.
```
╭─mcamp on butler in ~
╰─ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.05 (Stoat), 23.05.20230709.510d721`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

╭─mcamp on butler in ~
╰─ nvidia-smi                               
No devices were found
╭─mcamp on butler in ~
╰─ status nvidia-persistenced.service
[sudo] password for mcamp: 
● nvidia-persistenced.service - NVIDIA Persistence Daemon
     Loaded: loaded (/etc/systemd/system/nvidia-persistenced.service; enabled; preset: enabled)
     Active: active (running) since Thu 2023-08-03 15:52:28 CDT; 48s ago
    Process: 1193 ExecStart=/nix/store/kd0hsh948ghq8yjr8sk0lyqf17sgw9hb-nvidia-persistenced-530.41.03/bin/nvidia-persistenced --verbose (code=exited, status=0/SUCCESS)
   Main PID: 1208 (nvidia-persiste)
         IP: 0B in, 0B out
         IO: 4.5M read, 0B written
      Tasks: 1 (limit: 38141)
     Memory: 2.8M
        CPU: 518ms
     CGroup: /system.slice/nvidia-persistenced.service
             └─1208 /nix/store/kd0hsh948ghq8yjr8sk0lyqf17sgw9hb-nvidia-persistenced-530.41.03/bin/nvidia-persistenced --verbose

Aug 03 15:52:28 butler systemd[1]: Starting NVIDIA Persistence Daemon...
Aug 03 15:52:28 butler nvidia-persistenced[1208]: Verbose syslog connection opened
Aug 03 15:52:28 butler nvidia-persistenced[1208]: Started (1208)
Aug 03 15:52:28 butler nvidia-persistenced[1208]: device 0000:01:00.0 - registered
Aug 03 15:52:28 butler nvidia-persistenced[1208]: device 0000:01:00.0 - failed to open.
Aug 03 15:52:28 butler nvidia-persistenced[1208]: Local RPC services initialized
Aug 03 15:52:28 butler systemd[1]: Started NVIDIA Persistence Daemon.
╭─mcamp on butler in ~
╰─ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247028
