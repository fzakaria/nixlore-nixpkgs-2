From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: keyd - "A key remapping daemon for linux"
Date: Thu, 26 Aug 2021 20:38:51 +0000
Message-ID: <132474.c906726931@nixpkgs.nixlore.dev>
In-Reply-To: <132474@nixpkgs.nixlore.dev>
References: <132474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132474#issuecomment-906726931
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried making a rudimentary derivation but currently I don't have a lot of time to spend on this. It would be nice if someone more experienced could pick this up and turn it into a proper derivation. Notably the paths for the config file, log file and lock file should be made into options or be set to some standard nix paths.

```nix
{ lib, stdenv, fetchgit, udev, git }:

let
  pname = "keyd";
  version = "1.1.2";
in stdenv.mkDerivation rec {
  inherit version pname;

  src = fetchgit {
    url = "https://github.com/rvaiya/keyd.git";
    rev = "refs/tags/v${version}";
    sha256 = "sha256-E9WHCJxTGwvkrwm4zXFye53nJU9GFtovIxRrpoL/VtM=";
  };

  buildInputs = [ git udev ];

  patches = [
    ./keyd.patch
  ];

  buildPhase = ''
    make LOCK_FILE=/home/xxx/.keyd/keyd.lock LOG_FILE=/home/xxx/.keyd/keyd.log CONFIG_DIR=/home/xxx/.keyd
  '';

  installPhase = ''
    make install DESTDIR=$out PREFIX=
  '';

  meta = {
    description = "A key remapping daemon for linux.";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
  };
}
```
The C source and Makefile had to be patched to allow for path customization, but this should probably be taken up with upstream.
```patch
diff --git a/Makefile b/Makefile
index 8f90462..3563b80 100644
--- a/Makefile
+++ b/Makefile
@@ -3,9 +3,13 @@
 DESTDIR=
 PREFIX=/usr
 
+CONFIG_DIR=/etc/keyd
+LOCK_FILE=/var/lock/keyd.lock
+LOG_FILE=/var/log/keyd.log
+
 VERSION=1.1.2
 GIT_HASH=$(shell git describe --no-match --always --abbrev=40 --dirty)
-CFLAGS=-DVERSION=\"$(VERSION)\" -DGIT_COMMIT_HASH=\"$(GIT_HASH)\"
+CFLAGS=-DVERSION=\"$(VERSION)\" -DGIT_COMMIT_HASH=\"$(GIT_HASH)\" -DLOCK_FILE=\"$(LOCK_FILE)\" -DLOG_FILE=\"$(LOG_FILE)\" -DCONFIG_DIR=\"$(CONFIG_DIR)\"
 
 all:
 	mkdir -p bin
diff --git a/src/config.h b/src/config.h
index a6465b8..3a53043 100644
--- a/src/config.h
+++ b/src/config.h
@@ -29,7 +29,11 @@
 #include "keys.h"
 
 #define MAX_LAYERS 32
+
+#ifndef CONFIG_DIR
 #define CONFIG_DIR "/etc/keyd"
+#endif
+
 #define MAX_LAYER_NAME_LEN 256
 #define MAX_MACRO_SIZE 256
 #define MAX_MACROS 256
diff --git a/src/main.c b/src/main.c
index 86dbc7e..a697170 100644
--- a/src/main.c
+++ b/src/main.c
@@ -42,8 +42,14 @@
 
 #define UINPUT_DEVICE_NAME "keyd virtual keyboard"
 #define MAX_KEYBOARDS 256
+
+#ifndef LOCK_FILE
 #define LOCK_FILE "/var/lock/keyd.lock"
+#endif
+
+#ifndef LOG_FILE
 #define LOG_FILE "/var/log/keyd.log" //Only used when running as a daemon.
+#endif
 
 #ifdef DEBUG
 	#define dbg(fmt, ...) warn("%s:%d: "fmt, __FILE__, __LINE__, ## __VA_ARGS__)
```

One can also define a systemd service for it (but I'm not using it that way so I haven't tested it).
```bash
systemd.user.services."keyd" = {
  Unit = {
    Description = "key remapping daemon";
    #Requires = "local-fs.target";
    #After = "local-fs.target";
  };

  Service = {
    Type = "simple";
    ExecStart = "${pkgs.keyd}/bin/keyd";
  };
};
```
