From: "boeyms" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gprbuild build on Darwin
Date: Wed, 08 Feb 2023 12:49:39 +0000
Message-ID: <211526.c1422544043@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526#issuecomment-1422544043
X-GitHub-Login: boeyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for replying in a piecemeal manner: I'm having trouble with writing a unified explanation for everything.

### On pre-built Darwin GPRBuild binaries

> Another thing is, that it seems to be possible to build gprbuild on macOS (I think there are even prebuilt binaries), so maybe something else is wrong?

The Darwin GPRBuild binaries that are downloadable from the Alire project (e.g. [Alire project gprbuild-22.0.0-1](https://github.com/alire-project/GNAT-FSF-builds/releases/tag/gprbuild-22.0.0-1)) appear to me to only be builds of the bootstrap version of GPRBuild, since I have only found them able to build XML/Ada and the full version of GPRBuild, not other packages that require GPRBuild.  Their behaviour with respect to building XML/Ada and the full GPRBuild appears to be the same as that of the existing bootstrap GPRBuild Nix package (gprbuild-boot).

### On dylib install names

In the following, you can read "dylib" as short hand for "Darwin/macOS dynamic shared library".

`fixDarwinDylibNames` doesn't currently fix the problem here because the only dylib dependencies that it rewrites into absolute Nix store paths are those that are purely basenames (e.g. `libfoo.1.1.0.dylib`); it does not touch any references with any additional path components, be they relative (e.g. `dir1/dir2/libfoo.1.1.0.dylib`) or absolute (e.g. `/root/dir1/libfoo.1.1.0.dylib`).  Before any changes, GPRbuild gives us dylib references of the form `@rpath/<dylib_basename>`, e.g. `@rpath/libfoo.1.1.0.dylib`.

These arise because the default GPRBuild configuration contains the following, which tells GPRBuild what install name to embed in a dylib when it links it:
```xml
  <!--  Darwin (MacOS): not applicable to iOS  -->
  <configuration>
    <compilers negate="true">
       <compiler runtime="ios-simulator" />
    </compilers>
    <targets>
       <target name="^i.86-.*darwin.*$" />
       <target name="^powerpc-.*darwin.*$" />
       <target name="^x86_64-.*darwin.*$" />
       <target name="^aarch64-.*darwin.*$" />
    </targets>
    <config>
    <!-- ... -->
   for Library_Install_Name_Option use "-Wl,-install_name,@rpath";
    <!-- ... -->
    </config>
  </configuration>
```
(The above comes from https://github.com/AdaCore/gprconfig_kb/blob/v23.0.0/db/linker.xml, which the `gprbuild-boot` and `gprbuild` packages install into `<nix_store_package_root>/share/gprconfig/linker.xml`.)
