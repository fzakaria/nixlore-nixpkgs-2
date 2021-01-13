From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ofono: load configuration from outside the nix store
Date: Wed, 13 Jan 2021 09:22:59 +0000
Message-ID: <109109.c759319601@nixpkgs.nixlore.dev>
In-Reply-To: <109109@nixpkgs.nixlore.dev>
References: <109109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109109#issuecomment-759319601
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proposed workaround does not work: 

```
  libtool: install: /nix/store/87ipxqn2ah5ba282cnip9z4mm3dbczjc-coreutils-8.32/bin/install -c src/ofonod /nix/store/16yqn13rld3d2d76f8kxn4jbzp13dlm5-ofono-1.31/sbin/ofonod
   /nix/store/87ipxqn2ah5ba282cnip9z4mm3dbczjc-coreutils-8.32/bin/mkdir -p '/etc/ofono'
  /nix/store/87ipxqn2ah5ba282cnip9z4mm3dbczjc-coreutils-8.32/bin/mkdir: cannot create directory '/etc/ofono': Permission denied
  make[2]: *** [Makefile:4149: install-dist_confDATA] Error 1
  make[1]: *** [Makefile:4777: install-am] Error 2
  make: *** [Makefile:4770: install] Error 2
```

```diff
diff --git a/pkgs/tools/networking/ofono/default.nix b/pkgs/tools/networking/ofono/default.nix
index 5dafb1e5639..289df6e4b6c 100644
--- a/pkgs/tools/networking/ofono/default.nix
+++ b/pkgs/tools/networking/ofono/default.nix
@@ -42,14 +42,12 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-dbusconfdir=${placeholder "out"}/share"
+    "--sysconfdir=/etc"
     "--with-systemdunitdir=${placeholder "out"}/lib/systemd/system"
     "--enable-external-ell"
   ];
 
-  postInstall = ''
-    rm -r $out/etc/ofono
-    ln -s /etc/ofono $out/etc/ofono
-  '';
+  installFlags = [ "SYSCONFDIR=${placeholder "out"}/etc" ];
 
   enableParallelBuilding = true;
   enableParallelChecking = false;
```
