From: "quidome" <quidome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openconnect: hardcoded paths in vpnc script makes resolvconf is always using the fallback
Date: Thu, 26 Nov 2020 11:08:50 +0000
Message-ID: <105020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105020
X-GitHub-Login: quidome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The default script that openconnect runs after connecting is managing things like adding dns settings to dns resolver. The openconnect package fetches a vpnc script from somewhere and does not patch it.

This breaks dns config for at least openresolv when interfaces (re)connect. The resolvconf will be rewritten and the vpn dns settings will be lost.

**To Reproduce**
Steps to reproduce the behavior:
1. bring up a vpn connection using openconnect
2. bring any resolvconf managed interface up or down
3. cat /etc/resolv.conf and see the vpn settings are missing

**Expected behavior**
The vpnc-script should envoke resolvconf the proper way so that resolvconf will build a proper config upon interface changes.

**Screenshots**
after the vpn connection is establised, resolvconf should be aware of the config:
```
$ resolvconf -l
# resolv.conf from tun0
nameserver 1.1.1.1
nameserver 1.1.2.2
search local.my.company.domain
```
When using the script provided by the openconnect package, this won't happen.

**Additional context**

The problem is about the paths used in the script. In order to determine which resolve.conf method is needed, it is checking for the existence of files. In my case it checks for /sbin/resolvconf. This absolute path is also used further down the script when actually feeding the dns info to resolvconf.

I made it work for me by patching the file:
```
--- /nix/store/4flbwghn930vyx0s70d29xr5wgp35sz3-vpnc-scripts-c0122e8/vpnc-script        1970-01-01 01:00:01.000000000 +0100
+++ /home/me/.config/openconnect/vpnc-script       2020-11-25 11:30:38.177095464 +0100
@@ -132,7 +132,7 @@
 elif [ -x /usr/bin/busctl ] && [ ${RESOLVEDENABLED} = 1 ]; then  # For systemd-resolved (version 229 and above)
        MODIFYRESOLVCONF=modify_resolved_manager
        RESTORERESOLVCONF=restore_resolved_manager
-elif [ -x /sbin/resolvconf ]; then # Optional tool on Debian, Ubuntu, Gentoo and FreeBSD
+elif command -v resolvconf; then # Optional tool on Debian, Ubuntu, Gentoo and FreeBSD
        MODIFYRESOLVCONF=modify_resolvconf_manager
        RESTORERESOLVCONF=restore_resolvconf_manager
 elif [ -x /sbin/netconfig ]; then # tool on Suse after 11.1
@@ -685,11 +685,11 @@
                NEW_RESOLVCONF="$NEW_RESOLVCONF
 search $CISCO_DEF_DOMAIN"
        fi
-       echo "$NEW_RESOLVCONF" | /sbin/resolvconf -a $TUNDEV
+       echo "$NEW_RESOLVCONF" | resolvconf -a $TUNDEV
 }
 
 restore_resolvconf_manager() {
-       /sbin/resolvconf -d $TUNDEV
+       resolvconf -d $TUNDEV
 }
 
 AF_INET=2
```
But this might not be the best way to fix it.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.78, NixOS, 20.09.2016.19db3e5ea27 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(me): `""`
 - channels(root): `"nixos-20.09.2016.19db3e5ea27, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105020
