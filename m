From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple SBCL versions load wrong ASDF file
Date: Tue, 13 Apr 2021 15:28:25 +0000
Message-ID: <119343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119343
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have SBCL 2.0.8 installed at the system level, and SBCL 2.1.2 in a project-level `flake.nix`. Running `sbcl` at a toplevel shell works fine, but if I do `nix develop` in my project and run `common-lisp.sh` to have all my `lispPackages` dependencies available, I get an error that SBCL can't load an ASDF `.fasl` file compiled under SBCL 2.0.8.

**To Reproduce**
Steps to reproduce the behavior:
1. Install SBCL 2.0.8 system-wide (NixOS 20.09 channel)
2. Install SBCL 2.1.2 project-local (NixOS unstable channel)
3. Run `nix develop` in the project.
4. Run `common-lisp.sh`

Here's my flake for reference:
```nix
{
   inputs = {
     unstable-pkgs.url = "github:nixos/nixpkgs/nixos-unstable";
     lisp-overlay.url = "github:nix-lisp/lisp-overlay";
   };
   outputs = { self, pkgs, unstable-pkgs, lisp-overlay }: {
     defaultPackage."x86_64-linux" = let sys = "x86_64-linux";
     in with import unstable-pkgs { system = sys; };
     let lisp = import lisp-overlay { system = sys; };
     in lispPackages.buildLispPackage {
       baseName = "poundcake";
       packageName = "poundcake";
       description = "";
       version = "1";
       src = ./.;
       buildInputs = [
         glib
         gtk3
         gnome3.libsoup
         libGL
         sbcl
         gdk-pixbuf
         webkit
         lispPackages.clwrapper
       ];
       propagatedBuildInputs = [ gdk-pixbuf webkit ];
       deps = (with lispPackages; [
         asdf
         cl-webkit2
         cl-cffi-gtk
         bordeaux-threads
         alexandria
         serapeum
         lparallel
         jonathan
       ])
       # Add some packages missing from nixpkgs.
         ++ (with lisp; [
           defstar
           sycamore
           atomics
           closer-mop
           hunchentoot
           hunchensocket
         ]);
     };
   };
 }
```
**Expected behavior**
The project-local environment should contain only SBCL 2.1.2 compiled files when I run `common-lisp.sh`

**Screenshots**
Here is what SBCL prints at launch:
```
This is SBCL 2.1.2.nixos, an implementation of ANSI Common Lisp.
More information about SBCL is available at <http://www.sbcl.org/>.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.

debugger invoked on a SB-FASL::INVALID-FASL-VERSION in thread
#<THREAD "main thread" RUNNING {10015A8103}>:
  #<SB-SYS:FD-STREAM for "file /nix/store/4bski33hl8d7c2pqg07bfkgzg2hgl5zq-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl" {10015F4DE3}>
  is a fasl file compiled with SBCL 2.0.8.nixos, and can't be loaded into SBCL
  2.1.2.nixos.
```
Within the project shell,
```
> which common-lisp.sh
/nix/store/d3w9c039i4pxwwyf08qqnkrm8ckynfpa-cl-wrapper-script/bin/common-lisp.sh
```
Notice that that path is in a different derivation than what SBCL used to load ASDF.

**Notify maintainers**
@tohl @7c6f434c

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 20.09.20210402.42a03e4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [sbcl, lispPackages.clwrapper]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119343
