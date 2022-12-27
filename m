From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pacemaker doesn't appear to be fully functional in general after restarting and ocf resources don't work
Date: Tue, 27 Dec 2022 00:23:42 +0000
Message-ID: <207891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207891
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In a nutshell pacemaker as currently packaged seems to only be barely functional. At a minimum when you systemd restart pacemaker it refuses to start due to files being owned by root.

But if you attempt to use an ocf resource, as an example IPaddr2 it won't work and shows up as:
```
[root@cl1:~]# crm_resource 
Full List of Resources:
  * vip (ocf:heartbeat:IPaddr2):         Stopped (not installed) 
  * cat (systemd:canary-cat):    Started
```
And in the pacemaker logs I see:
```
Dec 26 17:35:30 cl1 pacemaker-controld[304569]:  notice: vip_monitor_0@cl1 output [ ocf-exit-reason:Setup problem: couldn't find command: ip\n/nix/store/xkrc8zxgvcvw8vx19d90cwxsl6bf3dpy-ocf-resource-agents/usr/lib/ocf/lib/heartbeat/ocf-shellfuncs: line 231: logger: command not found\n ]
```
Ok no probs, i'll just add iproute2 to the path for the service and restart and easy peasy lemon squeezy, but sadly no bueno, still same message. And when I enter the namespace for the pid, it def is there:
```
[root@cl1:~]# nsenter -a -t 304569

[root@cl1:/]# which ip
/run/current-system/sw/bin/ip
```
So poking around looking at the ocf-resources I found this function which appears to be what is generating that line:
```
check_binary () {
    if ! have_binary "$1"; then
        if [ "$OCF_NOT_RUNNING" = 7 ]; then
            # Chances are we have a fully setup OCF environment
            ocf_exit_reason "Setup problem: couldn't find command: $1"
        else 
            echo "Setup problem: couldn't find command: $1"
        fi
        exit $OCF_ERR_INSTALLED
    fi
}
```
Presumably we're hitting the else here not the if but if we poke at the IPaddr2 script we see it getting called here:
```
[root@cl1:~]# grep -C10 -R 'check_binary $IP' /nix/store/xkrc8zxgvcvw8vx19d90cwxsl6bf3dpy-ocf-resource-agents/usr/lib/ocf/resource.d/heartbeat/IPaddr2
                [ "$__OCF_ACTION" = start ] &&
                    ocf_log warn "using send_arp for infiniband because ipoibarping is not available (set arp_sender to \"send_arp\" to suppress this message)"
                check_binary $SENDARP
                ARP_SENDER=send_arp
            fi
        fi
    fi
}

ip_validate() {
    check_binary $IP2UTIL
    IP_CIP=

    if [ -n "$OCF_RESKEY_network_namespace" ]; then
        OCF_RESKEY_network_namespace= exec $IP2UTIL netns exec "$OCF_RESKEY_network_namespace" "$0" "$__OCF_ACTION"
    fi

    ip_init

    set_send_arp_program
```
So whatever IP2UTIL was is what its looking for, and if we look at the top of that shell lib with check binary there is a ton of stuff that looks super sus or probably worth fixing up to point to full nix paths instead of relying on env setup (esp the ping and ssh vars)
```
# Binaries and binary options for use in Resource Agents
: ${AWK:=gawk}
: ${EGREP:="/nix/store/86bp03jkmsl6f92w0yzg4s59g5mhxwmy-gnugrep-3.7/bin/grep -E"}
: ${IFCONFIG_A_OPT:=""}        
: ${MAILCMD:=mail}                         
: ${PING:=/bin/ping}                                                                     
: ${SH:=/nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash}
: ${TEST:=/nix/store/a7gvj343m05j2s32xcnwr35v31ynlypr-coreutils-9.1/bin/test}
: ${TESTPROG:=/nix/store/a7gvj343m05j2s32xcnwr35v31ynlypr-coreutils-9.1/bin/test}
                                            
# Entries that should probably be removed
: ${BASENAME:=basename}
: ${BLOCKDEV:=blockdev}
: ${CAT:=cat}
: ${FSCK:=fsck} 
: ${FUSER:=fuser}                                                                        
: ${GETENT:=getent}
: ${GREP:=grep}
: ${IFCONFIG:=ifconfig}                                                                  
: ${IPTABLES:=iptables}                   
## for cases that are known not to be serviceable with iptables-nft impl.
: ${IPTABLES_LEGACY:=iptables-legacy}
: ${IP2UTIL:=ip}
: ${MDADM:=mdadm}                                                                                                                                                                  
: ${MODPROBE:=modprobe}
: ${MOUNT:=mount}
: ${MSGFMT:=msgfmt}
: ${NETSTAT:=netstat}                                                                                                                                                              
: ${PERL:=perl}
: ${RAIDSTART:=raidstart}                                                                                                                                                          
: ${RAIDSTOP:=raidstop}                                                                                                                                                            
: ${ROUTE:=route}                                                                                                                                                                  
: ${UMOUNT:=umount}                                                                                                                                                                
: ${REBOOT:=reboot}                                                                                                                                                                
: ${POWEROFF_CMD:=poweroff}                                                                                                                                                        
: ${WGET:=wget}                                                                                                                                                                    
: ${WHOAMI:=whoami}
: ${STRINGSCMD:=strings}                                                                                                                                                           
: ${SCP:=scp}                                                                            
: ${SSH:=/usr/bin/ssh}                                                                                                                                                             
: ${SWIG:=swig}                      
: ${GZIP_PROG:=gzip}               
: ${TAR:=tar} 
: ${MD5:=md5}
: ${DRBDADM:=drbdadm}
: ${DRBDSETUP:=drbdsetup}
```
Also found this but not sure if this is an issue or not:
```
[root@cl1:/]# head /nix/store/04li8yml571zi32n6w30cvsbv6cvcbgh-resource-agents-4.10.0/share/resource-agents/ocft/configs/IPaddr2
# IPaddr2

CONFIG
        Agent IPaddr2
        AgentRoot /usr/lib/ocf/resource.d/heartbeat
        HangTimeout 20
```
### Steps To Reproduce
Steps to reproduce the behavior:

I'm using basically this derp module to test on a 3 node cluster, could update/add to the nixos tests if I could get some pointers on debugging/testing those its all new to me but the existing unit test for pacemaker has gaps.
```
{ config, lib, pkgs, ... }:

with lib;

let
  cfg = config.services.role.cluster;
  pkgdeps = [ pkgs.ocf-resource-agents pkgs.iproute2 ];
  pacemakerhack = "${pkgs.coreutils}/bin/chown -R hacluster:pacemaker /var/lib/pacemaker";

  corosyncResources = builtins.toFile "resources.xml" ''
    <resources>
      <primitive class="ocf" id="vip" provider="heartbeat" type="IPaddr2">
        <instance_attributes id="vip-instance_attributes">
          <nvpair id="vip-instance_attributes-cidr_netmask" name="cidr_netmask" value="24"/>
          <nvpair id="vip-instance_attributes-ip" name="ip" value="10.10.10.200"/>
          <nvpair id="vip-instance_attributes-nic" name="nic" value="enp1s0"/>
        </instance_attributes>
        <operations>
          <op id="vip-monitor-interval-30s" interval="30s" name="monitor"/>
          <op id="vip-start-interval-0s" interval="0s" name="start" timeout="20s"/>
          <op id="vip-stop-interval-0s" interval="0s" name="stop" timeout="20s"/>
        </operations>
      </primitive>
      <primitive id="cat" class="systemd" type="canary-cat">
        <operations>
          <op id="stop-cat" name="start" interval="0" timeout="1s"/>
          <op id="start-cat" name="start" interval="0" timeout="1s"/>
          <op id="monitor-cat" name="monitor" interval="1s" timeout="1s"/>
        </operations>
      </primitive>
    </resources>
  '';
  systemdSetupCorosync = pkgs.writeScriptBin "setup_corosync" ''
    #${pkgs.runtimeShell}
    set -eu
    AWK=${pkgs.gawk}/bin/awk
    PATH=$PATH:${pkgs.pacemaker}/bin

    # Since I have no stonith device, have to run in super cereal scary mode
    crm_attribute --type crm_config --name stonith-enabled --update false
    crm_attribute --type crm_config --name no-quorum-policy --update ignore
    cibadmin --replace --scope resources --xml-file ${corosyncResources}
  '';
in
{
  options.services.role.cluster = {
    enable = mkEnableOption "Designate if something isn't an ha cluster server";
  };

  config = mkIf cfg.enable {
    networking = {
      firewall = {
        allowedTCPPorts = [ 2224 3121 5403 ];
        allowedUDPPorts = [ 5404 5405 ];
      };
    };
    services.corosync = {
      enable = true;
      clusterName = "clu";
      nodelist = [
        {
          nodeid = 1;
          name = "cl1";
          ring_addrs = [ "10.10.10.6" ];
        }
        {
          nodeid = 2;
          name = "cl2";
          ring_addrs = [ "10.10.10.7" ];
        }
        {
          nodeid = 3;
          name = "cl3";
          ring_addrs = [ "10.10.10.8" ];
        }
      ];
    };

    # Look, if this is that critical I shouldn't share it because if people are
    # in my network they can muck with cluster resources... I'm already
    # compromised physically or otherwise probably mostly emotionally to be
    # honest.
    environment.etc."corosync/authkey" = {
      source = builtins.toFile "authkey"
        "testtesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttesttest";
      mode = "0400";
    };

    # So we can use the ocf ha agents though they no worky for ocf resources
    systemd.packages = pkgdeps;
    environment.systemPackages = pkgdeps;
    systemd.services.pacemaker.path = pkgdeps;
    systemd.services.corosync.path = pkgdeps;

    services.pacemaker.enable = true;

    # TODO: Should this get upstreamed? Just restarting the service right now
    # results in pacemaker/corosync being broken which is seemingly pointless
    # for a cluster. Figure out which fixes it properly for restarts/reboots in unit test?
    systemd.services.pacemaker.serviceConfig.ExecStartPre = pacemakerhack;
    systemd.services.pacemaker.serviceConfig.ExecStartPost = pacemakerhack;

    # Here to run/setup corosync after it boots, runs per node but thats OK, it
    # just replaces resources withwhat we configure here so its idempotent to
    # run multiple times.
    systemd.services.setup_corosync = {
      enable = true;
      after = [ "corosync.service" "pacemaker.service" ];
      serviceConfig.Type = "oneshot";
      script = "${systemdSetupCorosync}/bin/setup_corosync";
    };

    # yeeted from the tests for a systemd resource to test with
    systemd.services.canary-cat = {
      description = "netcat canary resource";
      serviceConfig.ExecStart = "${pkgs.netcat}/bin/nc -l discard";
    };
  };
}
```
### Expected behavior
A clear and concise description of what you expected to happen.

- systemctl restart pacemaker shouldn't fail by default due to permissions, you can work around this so nbd but should be fixed, trivial fix whatever
- ocf resources should "just work" so that you can manage ip addresses and then control systemd units as an example.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@astro @ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@cl1:~]# nix-shell -p nix-info --run "nix-info -m"
these 5 paths will be fetched (0.71 MiB download, 9.52 MiB unpacked):
  /nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0
  /nix/store/kmfaajdpyyyg319vfqni5jm9wkxjmf73-stdenv-linux
  /nix/store/mblgz65m3zv9x548a3d5m96fj2pbwr09-gnumake-4.3
  /nix/store/pr5n59mb4jzmfx6kanwxly0l07p861fg-patchelf-0.15.0
  /nix/store/y6aj732zm9m87c82fpvf103a1xb22blp-file-5.43
copying path '/nix/store/dq0xwmsk1g0i2ayg6pb7y87na2knzylh-gcc-wrapper-11.3.0' from 'http://nixcache.home.arpa'...
copying path '/nix/store/y6aj732zm9m87c82fpvf103a1xb22blp-file-5.43' from 'http://nixcache.home.arpa'...
copying path '/nix/store/mblgz65m3zv9x548a3d5m96fj2pbwr09-gnumake-4.3' from 'http://nixcache.home.arpa'...
copying path '/nix/store/pr5n59mb4jzmfx6kanwxly0l07p861fg-patchelf-0.15.0' from 'http://nixcache.home.arpa'...
copying path '/nix/store/kmfaajdpyyyg319vfqni5jm9wkxjmf73-stdenv-linux' from 'http://nixcache.home.arpa'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 22.11 (Raccoon), 22.11.20221224.dac57a4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207891
