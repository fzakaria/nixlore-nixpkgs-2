From: "lenzj" <lenzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python38Packages.soco fails to build
Date: Tue, 09 Mar 2021 01:05:53 +0000
Message-ID: <115466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115466
X-GitHub-Login: lenzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unable to install python38Packages.soco due to a package test failure.

**To Reproduce**
```
$ nix-build '<nixpkgs>' -A python38Packages.soco
...
tests/test_musicservices.py::test_sonos_uri_from_id PASSED               [ 75%]
tests/test_musicservices.py::test_desc PASSED                            [ 75%]
tests/test_musicservices.py::test_desc_from_uri FAILED                   [ 76%]    
tests/test_new_datastructures.py::TestResource::test_create_didl_resource_with_no_params PASSED [ 76%]
tests/test_new_datastructures.py::TestResource::test_create_didl_resource PASSED [ 77%]
...
tests/test_utils.py::test_deprecation PASSED                             [ 99%]
tests/test_xml.py::test_ns_tag PASSED                                    [100%]
                                                                                       
=================================== FAILURES ===================================
______________________________ test_desc_from_uri ______________________________
                                                                                       
    def test_desc_from_uri():                                                          
        URI = 'x-sonos-http:track%3a3402413.mp3?sid=2&amp;flags=32&amp;sn=1'   
>       assert desc_from_uri(URI) == 'SA_RINCON2311_12345678'                  
E       AssertionError: assert 'RINCON_AssociatedZPUDN' == 'SA_RINCON2311_12345678'
E         - SA_RINCON2311_12345678                                                                                                                                            
E         + RINCON_AssociatedZPUDN                                                     
                                                                                                                                                                              
tests/test_musicservices.py:315: AssertionError                                                                                                                               
================= 1 failed, 184 passed, 66 deselected in 8.65s =================                                                                                              
builder for '/nix/store/z3avb2f75mfa35bkf5yqp7jmlfn1g5jc-python3.8-soco-0.19.drv' failed with exit code 1
error: build of '/nix/store/z3avb2f75mfa35bkf5yqp7jmlfn1g5jc-python3.8-soco-0.19.drv' failed
```
**Expected behavior**
Successful build

**Additional context**
This package is a dependency for the "beets" package and is preventing beets from a successful build.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100, NixOS, 20.09.3398.f26c6ddc472 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(user): `""`
 - channels(root): `"nixos-20.09.3398.f26c6ddc472"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115466
