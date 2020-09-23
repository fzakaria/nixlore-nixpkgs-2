From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NFS seems to be not able to restrict IPV6 address range
Date: Wed, 23 Sep 2020 14:29:37 +0000
Message-ID: <98567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98567
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
In the `services.nfs.server.exports` option, I specified the IPV4 range as `192.168.1.0/24` and did not specify the ipv6 address. I thought it will automatically forbid access through ipv6. However, I find that I can mount the exported point from a machine with a global IPV6 address and this machine is not in the same subnet with the nfs server.

**To Reproduce**
Steps to reproduce the behavior:
1. Set the nfs related options as
```
services.nfs.server.enable = true;
  	services.nfs.server.exports = ''
    	/export/data1                 192.168.1.0/24 (rw,insecure,no_subtree_check) 
''
```
2. check the ipv6 address of the nfs6 server with ip addr
3. on an external machine that has enabled ipv6, run command
```
sudo mount '[ipv6 address]:/export/data1' /some/mounting/point
```
4. The mounting will succeed.

**Expected behavior**
A clear and concise description of what you expected to happen.
As I didn't specify the ipv6 options in `servers.nfs.server.export`, shouldn't it disallow me from mounting the exported fs with a ipv6 address?

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.03.2913.4bd1938e03e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/98567
