From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Empty (but defined) bridges.*.interfaces = [ ] doesn't trigger restart of `network-setup` service on config switch
Date: Sun, 20 Sep 2020 07:21:38 +0000
Message-ID: <98311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98311
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When a bridge is declared (in this case for container networking purposes) like this:
```
  networking = {                                                                
    interfaces.${brName} = {                                                    
      virtual = true;                                                           
      ipv4.addresses = [ {                                                      
        address      = hostIP;                                                  
        prefixLength = 24;                                                      
      } ];                                                                                                                                                                                     
    };                                                                          
                                                                                
    bridges.${brName}.interfaces = [ ];
(...)
```
it does not get created and set-up on `nixos-rebuild switch`. According to #50208 this is because the interfaces list is empty.

This breaks declarative containers and possibly other use cases where bridge creation is static (i.e. declarative) but config is done on-the-fly. One has to manually restart the `network-setup` service, the `bridge-netdev` service and, in case of containers, all the containers' services.

It also basically kills all the containers connected to the bridge.

**To Reproduce**
Steps to reproduce the behavior:
1. Declare a bridge as above
2. `nixos-rebuild switch`

**Expected behavior**
The declared bridge should be up with proper IP, etc. The containers connected to the bridge should be up and connected.

**Notify maintainers**

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.9, NixOS, 21.03pre243690.441a7da8080 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre243690.441a7da8080, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- containers
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98311
