From: "notgne2" <notgne2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware-horizon-client crashes upon attempting to connect
Date: Wed, 13 Jan 2021 20:40:03 +0000
Message-ID: <109312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109312
X-GitHub-Login: notgne2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`vmware-horizon-client` fails upon clicking connect, it will log something like this:

```
/nix/store/0ffypyakn16q8a79wii1bac37054mcwc-vmwareHorizonClientFiles/bin/vmware-view: line 88: 118107 Trace/breakpoint trap   (core dumped) "$binPath/bin/$binFile" "$@"
```

This appears to happen on any version of it, using the nixpkgs commit where it was first added still reproduces this issue when running on an up-to-date `nixos-unstable` system.

**To Reproduce**
1. `nix-shell -p vmware-horizon-client --run vmware-view`
2. Double-click "Add Server" or click "New Server"
3. Type anything into the name field
4. Click connect

**Expected behavior**

The client succesfully connects to the remote

**Additional context**

The issue may exist outside of the packaging, as it is reproducible using the nixpkgs commit where it was first added.

**Notify maintainers**
@buckley310 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 21.03.20210109.257cbbc (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(notgne2): `"nixos-21.03pre255377.11b75530a1f"`
 - channels(root): `"home-manager, nixos-21.03pre255377.11b75530a1f, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - vmware-horizon-client
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109312
