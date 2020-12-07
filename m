From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixops not installable
Date: Mon, 07 Dec 2020 19:25:50 +0000
Message-ID: <106275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106275
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Nixops depends on prettytable which recently got updated to version 2.0 which isn't compatible with python 2.

**To Reproduce**
Steps to reproduce the behavior:
1. nix run nixos.nixops

```                                                                         
  ❯ nix run nixos.nixops                                                      
  builder for '/nix/store/wv5mmzp3gwpn0vzm43shs14v1a3x1sv5-python2.7-prettytab  le-2.0.0.drv' failed with exit code 1; last 10 log lines:                       adding 'prettytable-2.0.0.dist-info/top_level.txt'                        
    adding 'prettytable-2.0.0.dist-info/RECORD'                               
    removing build/bdist.linux-x86_64/wheel                                   
    Finished executing setuptoolsBuildPhase                                   
    installing                                                                
    Executing pipInstallPhase                                                 
    /build/prettytable-2.0.0/dist /build/prettytable-2.0.0                    
    DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020.   Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 w  ill drop support for Python 2.7 in January 2021. More details about Python 2   support in pip can be found at https://pip.pypa.io/en/latest/development/re  lease-process/#python-2-support pip 21.0 will remove support for this functi  onality.                                                                        Processing ./prettytable-2.0.0-py2-none-any.whl                           
    ERROR: Package 'prettytable' requires a different Python: 2.7.18 not in '>  =3.6'                                                                         cannot build derivation '/nix/store/ry4xqs2acqh3a526qlpn3xblaqgzdn68-nixops-  1.7.drv': 1 dependencies couldn't be built                                    [0 built (1 failed)]                                                        
  error: build of '/nix/store/ry4xqs2acqh3a526qlpn3xblaqgzdn68-nixops-1.7.drv'   failed
```

**Expected behavior**
A shell with nixops in it.

**Additional context**
Recently nixops broke in nixos-unstable since it depends on an insecure package (python2.7-cryptography-2.9.2).

**Notify maintainers**

@domenkozar @AmineChikhaoui @FRidh 

**Metadata**

- system: `"x86_64-linux"`
- host os: `Linux 5.4.81, NixOS, 21.03pre256292.296793637b2 (Okapi)`
- multi-user?: `yes`                  
- sandbox: `relaxed`
- version: `nix-env (Nix) 2.3.9`
- channels(root): `"home-manager, nixos-21.03pre257339.83cbad92d73"`
- channels(user): `""`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106275
