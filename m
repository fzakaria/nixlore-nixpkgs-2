From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apkid: init at 2.1.1, python3Packages.yara-python: init at 4.0.5
Date: Sat, 10 Apr 2021 15:08:51 +0000
Message-ID: <117873.c817151050@nixpkgs.nixlore.dev>
In-Reply-To: <117873@nixpkgs.nixlore.dev>
References: <117873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117873#issuecomment-817151050
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is some mixup in python versions. I added the following lines before `prep-release.py`:

```
    echo $PYTHONPATH
    echo ${python3.interpreter}
```

The output:

```
  /nix/store/y1mhcjrx951lbdbf69v2wng33gc7lx1j-python3-3.9.2/lib/python3.9/site-packages:/nix/store/5xj5gfzw6vixan6gly92kcixygi220xm-python3.9-setuptools-54.2.0/lib/python3.9/site-packages:/nix/store/d5zajlkw3h88siwzzp0j81fpxw4p4pgq-python3.9-wheel-0.36.2/lib/python3.9/site-packages:/nix/store/vr4yqqmx0s999xspgprnw7r3d1609hac-python3.9-pip-21.0.1/lib/python3.9/site-packages:/nix/store/0nimsb38rsy0b8xz98cmf45v77z062nb-python3.9-pytest-6.2.2/lib/python3.9/site-packages:/nix/store/24xhsbka49nkvpkx85y284vjww51vk5q-python3.9-atomicwrites-1.4.0/lib/python3.9/site-packages:/nix/store/7zc8kl6j1vnkqgrpnig3vd11xw9xp27a-python3.9-attrs-20.3.0/lib/python3.9/site-packages:/nix/store/h3ba7qb39q90a8azb0yhs0b3rnpx3957-python3.9-iniconfig-1.1.1/lib/python3.9/site-packages:/nix/store/fdflj59nvzwwyy24ihf514vv8fa5xipc-python3.9-more-itertools-8.7.0/lib/python3.9/site-packages:/nix/store/xv4g57clcaz5whcjlcwndrfmc3vip01j-python3.9-six-1.15.0/lib/python3.9/site-packages:/nix/store/lk72d4wzl4ny0n0g74ga773shc9m49lj-python3.9-packaging-20.9/lib/python3.9/site-packages:/nix/store/vb160h3dgwhnka7cianc88h8m5wmi4hr-python3.9-pyparsing-2.4.7/lib/python3.9/site-packages:/nix/store/b88v2nd87q3nix7apkp8ggg1czy0pfgd-python3.9-pluggy-0.13.1/lib/python3.9/site-packages:/nix/store/pba32ipi5v756l2wcza6vw1ar16bnigr-python3.9-importlib-metadata-1.7.0/lib/python3.9/site-packages:/nix/store/hhzjaqbc95m7gkwi70v5m5d6a8q2vlqz-python3.9-zipp-3.4.0/lib/python3.9/site-packages:/nix/store/fyr0543r43xmr07skdnr65amzwi1hyxm-python3.9-py-1.9.0/lib/python3.9/site-packages:/nix/store/d83fq4kgbcjpgh70j7k0x5q7zn4i5sqq-python3.9-toml-0.10.2/lib/python3.9/site-packages:/nix/store/03rzb9nafy59c0as4z4vqf2xbabvfx5v-python3.9-wcwidth-0.2.5/lib/python3.9/site-packages:/nix/store/j5znnmg7liz8s1vv5748xqz9irgbba60-python3.9-yara-python-4.0.5/lib/python3.9/site-packages
  /nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/bin/python3.8
```

Python3.8 interpreter, Python3.9 dependencies.

Here's a patch to fix the problem:

```diff
diff --git a/pkgs/development/python-modules/apkid/default.nix b/pkgs/development/python-modules/apkid/default.nix
index 17664afe055..757834367b0 100644
--- a/pkgs/development/python-modules/apkid/default.nix
+++ b/pkgs/development/python-modules/apkid/default.nix
@@ -1,12 +1,9 @@
 { lib
-, buildPythonPackage
 , fetchFromGitHub
-, pytestCheckHook
-, yara-python
 , python3
 }:
 
-buildPythonPackage rec {
+python3.pkgs.buildPythonPackage rec {
   pname = "apkid";
   version = "2.1.1";
 
@@ -18,11 +15,11 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    yara-python
+    python3.pkgs.yara-python
   ];
 
   checkInputs = [
-    pytestCheckHook
+    python3.pkgs.pytestCheckHook
   ];
 
   preBuild = ''

 ```
