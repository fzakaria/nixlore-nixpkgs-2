From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.python310Packages.ifcopenshell: Out-of-date 210410 -> Latest Version.
Date: Thu, 01 Sep 2022 07:01:28 +0000
Message-ID: <188049.c1233832657@nixpkgs.nixlore.dev>
In-Reply-To: <188049@nixpkgs.nixlore.dev>
References: <188049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188049#issuecomment-1233832657
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a few days ago, in the latest version of ifcopenshell
Another new error occurred. So the build now fails on mac as well. (Previously, builds were only available on Mac.)
Now, maybe it needs the lib and bin folders under the global path(nix store) python installed,

```
error: builder for '/nix/store/65qhxngq2wjzwwpy87q0b8qsx6sizk0f-python3.10-ifcopenshell-master.drv' failed with exit code 2;
       last 10 log lines:
       > -- Installing: /nix/store/9h9jln7v9x5cbiakja9imgs9vgmp26c2-python3.10-ifcopenshell-master/include/serializers/schema_dependent/XmlSerializer.cpp
       > CMake Error at ifcwrap/cmake_install.cmake:49 (file):
       >   file cannot create directory:
       >   /nix/store/c4i6xn02gfljkh7n84f0qm2nbk3a5bd7-python3-3.10.6/lib/python3.10/site-packages/ifcopenshell.
       >   Maybe need administrative privileges.
       > Call Stack (most recent call first):
       >   cmake_install.cmake:574 (include)
       >
       >
       > make: *** [Makefile:120: install] Error 1
       For full logs, run 'nix log /nix/store/65qhxngq2wjzwwpy87q0b8qsx6sizk0f-python3.10-ifcopenshell-master.drv'.
error: 1 dependencies of derivation '/nix/store/4v61z1k87yflv7x014vqn6hi54knnh84-python3-3.10.6-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/drry2q44vpgm2gippci3agshx74prf6i-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/34bc7879naqmpbq3v9n51siq6zmjflw9-darwin-system-22.11.20220901.b57e495+darwin4.80cec51.drv' failed to build
```
