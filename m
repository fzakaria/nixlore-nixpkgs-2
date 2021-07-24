From: "Zhaith-Izaliel" <Zhaith-Izaliel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tests fail during build phase
Date: Sat, 24 Jul 2021 01:58:30 +0000
Message-ID: <131297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131297
X-GitHub-Login: Zhaith-Izaliel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
During the build phase, the tests fail and so the package isn't build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.printing.enable = true;` in your config
2. Run `nixos-rebuild switch --upgrade` as root

### Expected behavior
The package build and the tests don't fail

### Outpouts
```console
====================================================                                                                                                                [879/1488]
   system-config-printer 1.5.12: ./test-suite.log                                                                                                                             
====================================================                                                                                                                          
                                                                                                                                                                              
# TOTAL: 2                                                                                                                                                                    
# PASS:  1                                                                                                                                                                    
# SKIP:  0                                                                                                                                                                    
# XFAIL: 0                                                                                                                                                                    
# FAIL:  1                                                                                                                                                                    
# XPASS: 0                                                                                                                                                                    
# ERROR: 0                                                                                                                                                                    
                                                                                                                                                                              
.. contents:: :depth: 2                                                                                                                                                       
                                                                                                                                                                              
FAIL: test-xml-validity.sh                                                                                                                                                    
==========================                                                                                                                                                    
                                                                                                                                                                              
./xml/preferreddrivers.xml validates                                                                                                                                          
Validating ./xml/preferreddrivers.xml                                                                                                                                         
Traceback (most recent call last):                                                                                                                                            
  File "/build/source/./xml/validate.py", line 79, in <module>                                                                                                                
    if not validator.validate ():
  File "/build/source/./xml/validate.py", line 38, in validate
    (drivertypes, preferenceorder) = preferreddrivers.getchildren ()
AttributeError: 'xml.etree.ElementTree.Element' object has no attribute 'getchildren'
FAIL test-xml-validity.sh (exit status: 1)

============================================================================
Testsuite summary for system-config-printer 1.5.12
============================================================================
# TOTAL: 2
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log
============================================================================
```
I am, however, not sure if it is a problem on my side, and if it is, then sorry for the meaningless issue :/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131297
