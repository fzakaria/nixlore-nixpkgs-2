From: "NaN-git" <NaN-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 21.05: Race condition in scripted network setup
Date: Tue, 22 Jun 2021 15:51:42 +0000
Message-ID: <127807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127807
X-GitHub-Login: NaN-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm running NixOS 21.05 on a server with several ethernet interfaces and VLANs with static IP addresses. After boot sometimes some VLAN interfaces have no IP address because the `network-address-` service has failed. The VLAN interface is up after boot.

**Expected behavior**
All VLAN interfaces should get the assigned static IP addresses.

**Additional context**
As example the service `network-addresses-eno2.103.service` fails with
```
Starting Address configuration of eno2.103...
Starting RTNETLINK answers: Network is down
```
Other VLANs on eno2 got their IP addresses. Also I've seen cases where all VLAN interfaces of a master interface had no IP address.

**Analysis**: At the end of `createVlanDevice` (https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/tasks/network-interfaces-scripted.nix#L517) the VLAN interface is not required to be up. Then the `network-address-` service is started, but it requires the interface to be up (https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/tasks/network-interfaces-scripted.nix#L517), which might not be the case, if the master interface isn't up yet, resulting in failure. An IP address can be assigned to an interface, when it is down, but adding a route with `ip route` would not work. 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.05.20210605.5de44c1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - nixpkgs: `/nix/store/3jxr2pgi2yx614fcywam9h1n1aswkq0n-0p3wmqjpa9ra4bcdx6lrjsvbrhmjq5lv-source`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: tasks/network-interfaces-scripted.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127807
