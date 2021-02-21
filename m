From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mingwW64: rhash 1.4.0 derivation fails to install
Date: Sun, 21 Feb 2021 13:36:53 +0000
Message-ID: <113742.c782859473@nixpkgs.nixlore.dev>
In-Reply-To: <113742@nixpkgs.nixlore.dev>
References: <113742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113742#issuecomment-782859473
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that `rhash` uses a non-standard configure script and it fails to detect that we are building for MinGW (thus the binary is called `rhash.exe` and not `rhash`. My lazy fix was to patch `./configure` to check if `HOST_OS` is already set before attempting to autodetect it.

```nix
  rhash = pkgs.rhash.overrideAttrs (old: rec {
    patches = [ ./set_host_os.patch ];

    configurePhase = ''
      export HOST_OS=MINGW64
      ./configure --prefix=$out
    '';
  });
```

`set_host_os.patch`:
```patch
diff --git a/configure b/configure
index 43f1401..f9800eb 100755
--- a/configure
+++ b/configure
@@ -361,7 +361,10 @@ EOF
 
 # detect host and target OS
 start_check "target OS"
-HOST_OS=$(uname -s 2>&1)
+
+if [[ -z "${HOST_OS+set}" ]]; then
+    HOST_OS=$(uname -s 2>&1)
+fi
 case "$HOST_OS" in
   Linux|FreeBSD|NetBSD|OpenBSD|DragonFly|BSD/OS|Darwin|SunOS|QNX|GNU|MorphOS|AIX|AmigaOS|Haiku)
     ;;
```

There is probably a better way to do it but this is working for me now.
