From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netevent: init at 20201018
Date: Mon, 19 Oct 2020 13:44:06 +0000
Message-ID: <101019.rc507757328@nixpkgs.nixlore.dev>
In-Reply-To: <101019.rc507226735@nixpkgs.nixlore.dev>
References: <101019@nixpkgs.nixlore.dev> <101019.rc507226735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101019#discussion_r507757328
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/netevent/default.nix b/pkgs/tools/inputmethods/netevent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mv netevent $out/bin/
> +
> +    mkdir -p $man/share/man/man1
> +    mv doc/netevent.1 $man/share/man/man1/netevent.1
> +
> +    mkdir -p $doc/share/doc/netevent
> +    cp doc/netevent.rst $doc/share/doc/netevent/netevent.rst
> +  '';

Here what I get:

```
 nix-build -A netevent
these derivations will be built:
  /nix/store/bxh7y6n33n4n46cyjn8fldbvl2idif1v-netevent-20201018.drv
building '/nix/store/bxh7y6n33n4n46cyjn8fldbvl2idif1v-netevent-20201018.drv'...
unpacking sources
unpacking source archive /nix/store/1k2ming61x2ga1kz43x39c5lg4q0ph1a-source
source root is source
patching sources
configuring
Checking for rst2man...rst2man
Checking for UI_DEV_SETUP (kernel >= 4.4)...ok
building
build flags: SHELL=/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash
g++ -g -Wall -Werror -Wno-unknown-pragmas  -std=c++14 -c -o src/main.o src/main.cpp -MMD -MT src/main.o -MF src/main.d
g++ -g -Wall -Werror -Wno-unknown-pragmas  -std=c++14 -c -o src/daemon.o src/daemon.cpp -MMD -MT src/daemon.o -MF src/daemon.d
g++ -g -Wall -Werror -Wno-unknown-pragmas  -std=c++14 -c -o src/writer.o src/writer.cpp -MMD -MT src/writer.o -MF src/writer.d
g++ -g -Wall -Werror -Wno-unknown-pragmas  -std=c++14 -c -o src/reader.o src/reader.cpp -MMD -MT src/reader.o -MF src/reader.d
g++ -g -Wall -Werror -Wno-unknown-pragmas  -std=c++14 -c -o src/socket.o src/socket.cpp -MMD -MT src/socket.o -MF src/socket.d
g++ -g -Wall -Werror -Wno-unknown-pragmas  -std=c++14 -c -o src/bitfield.o src/bitfield.cpp -MMD -MT src/bitfield.o -MF src/bitfield.d
g++ -g  -o netevent src/main.o src/daemon.o src/writer.o src/reader.o src/socket.o src/bitfield.o
rst2man doc/netevent.rst doc/netevent.1
installing
install flags: SHELL=/nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash install
make install-do
make[1]: Entering directory '/build/source'
install -dm755
install: missing file operand
Try 'install --help' for more information.
make[1]: *** [Makefile:67: install-do] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:64: install] Error 2
builder for '/nix/store/bxh7y6n33n4n46cyjn8fldbvl2idif1v-netevent-20201018.drv' failed with exit code 2
error: build of '/nix/store/bxh7y6n33n4n46cyjn8fldbvl2idif1v-netevent-20201018.drv' failed
```

Given the state of the configure file, I prefer to move things manually around.

If you find something better that actually works, i'm all for it.
