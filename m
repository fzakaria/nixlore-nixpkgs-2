From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 13:19:04 +0000
Message-ID: <88767.rc429635911@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429632720@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429632720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429635911
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    gsound
> +    libgudev
> +    json-glib
> +    vala
> +    gobject-introspection
> +  ];
> +
> +  configurePhase = "meson build --prefix=$out";

Commenting this lines result in:

```
building '/nix/store/llm9jqrmrxjai94zmixjabkqp58fcpdx-feedbackd-v0.0.0+git20200420.drv'...
unpacking sources
unpacking source archive /nix/store/gp03dsj195lq7mv0zn62ax6wjygacbfj-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420/share/doc/ -DCMAKE_INSTALL_INFODIR=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420/include -DCMAKE_INSTALL_SBINDIR=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_OSX_ARCHITECTURES=x86_64 -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/xl963aynx8r48p0aqn85vmmxywyr4ckx-feedbackd-v0.0.0+git20200420
CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
Specify --help for usage, or press the help button on the CMake GUI.
builder for '/nix/store/llm9jqrmrxjai94zmixjabkqp58fcpdx-feedbackd-v0.0.0+git20200420.drv' failed with exit code 1
```
