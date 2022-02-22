From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia GPU support broken in LXC/LXD
Date: Tue, 22 Feb 2022 22:59:25 +0000
Message-ID: <161431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161431
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using `nvidia.runtime=true` with `lxc launch` makes LXC unable to create the container.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `virtualisation.lxd.enable = true;`
2. `lxc launch ubuntu:20.04 mycontainer -c nvidia.runtime=true`
```console
$ lxc launch ubuntu:20.04 mycontainer -c nvidia.runtime=true
Creating mycontainer
Starting mycontainer
Error: Failed to run: /nix/store/dfqrhkf2vr3gqmaxn61h3gqg3np1wpdi-lxd-4.20/bin/.lxd-wrapped forkstart mycontainer /var/lib/lxd/containers /var/log/lxd/mycontainer/lxc.conf:
Try `lxc info --show-log local:mycontainer` for more info

$ lxc info --show-log local:mycontainer
Name: mycontainer
Status: STOPPED
Type: container
Architecture: x86_64
Created: 2022/02/22 22:45 GMT
Last Used: 2022/02/22 22:45 GMT

Log:

lxc mycontainer 20220222224534.857 WARN     cgfsng - cgroups/cgfsng.c:fchowmodat:1251 - No such file or directory - Failed to fchownat(40, memory.oom.group, 65536, 0, AT_EMPTY_PATH | AT_SYMLINK_NOFOLLOW )
lxc mycontainer 20220222224534.939 ERROR    conf - conf.c:run_buffer:321 - Script exited with status 1
lxc mycontainer 20220222224534.939 ERROR    conf - conf.c:lxc_setup:4381 - Failed to run mount hooks
lxc mycontainer 20220222224534.939 ERROR    start - start.c:do_start:1274 - Failed to setup container "mycontainer"
lxc mycontainer 20220222224534.939 ERROR    sync - sync.c:sync_wait:34 - An error occurred in another process (expected sequence number 4)
lxc mycontainer 20220222224534.942 WARN     network - network.c:lxc_delete_network_priv:3617 - Failed to rename interface with index 0 from "eth0" to its initial name "veth646f7af1"
lxc mycontainer 20220222224534.942 ERROR    start - start.c:__lxc_start:2068 - Failed to spawn container "mycontainer"
lxc mycontainer 20220222224534.942 ERROR    lxccontainer - lxccontainer.c:wait_on_daemonized_start:867 - Received container state "ABORTING" instead of "RUNNING"
lxc mycontainer 20220222224534.942 WARN     start - start.c:lxc_abort:1038 - No such process - Failed to send SIGKILL via pidfd 41 for process 8652
lxc 20220222224540.235 ERROR    af_unix - af_unix.c:lxc_abstract_unix_recv_fds_iov:218 - Connection reset by peer - Failed to receive response
lxc 20220222224540.236 ERROR    commands - commands.c:lxc_cmd_rsp_recv_fds:127 - Failed to receive file descriptors
```
### Expected behavior
I should be able to use my GPU in LXC containers: https://blog.simos.info/running-x11-software-in-lxd-containers/

### Additional context
I am sick of trying to work out how to debug the problem, but if someone who understands LXC/LXD knows how to get it to actually tell me what's going wrong, I can keep trying.

Here's how far I got.

Firstly, you need to set $LXD_LXC_HOOK to tell LXD where the LXC hooks are (https://github.com/lxc/lxd/blob/7cf7ff1403dab27ddb3798aa5ce9c48431401e36/lxd/instance/drivers/driver_lxc.go#L1041), otherwise it will look in /usr/share/lxc/hooks, which doesn't exist, and you'll see "The NVIDIA LXC hook couldn't be found". I did this by adding `--set LXD_LXC_HOOK ${lxc}/share/lxc/hooks` to the `wrapProgram` invocation in lxd's postInstall.

Next, you'll find that it fails because `nvidia-container-cli` isn't available, and you'll see "The NVIDIA container tools couldn't be found". This is in nixpkgs, but it's not exposed publicly anywhere; I get the feeling you're meant to use `mkNvidiaContainerPkg` to get at it, but because I couldn't find _any_ documentation indicating sensible values to use for `containerRuntimePath` and `configTemplate`, I just added `(callPackage /path/to/the/nixpkgs/libnvidia-container {})` to the `makeBinPath` call in the lxd derivation.

Then you're basically as far as I got! I also added `config.security.wrapperDir` to $PATH, because lxc was complaining about not being able to find newuidmap and newgidmap, as well as `glibc` to the `makeBinPath` call because it seemed to want `getent`, but neither helped the fundamental problem, and I can't work out how to make LXC or LXD print any more useful debugging information (like "the output of the hook that's failing"...)

### Notify maintainers

@fpletz @wucke13 @marsam

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.101, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(ash): `"home-manager-21.11, nixos-unstable-22.05pre356435.7f9b6e2babf"`
 - channels(root): `"nixos-21.11.336103.40ef692a55b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161431
