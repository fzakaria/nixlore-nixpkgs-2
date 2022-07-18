From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openldap clients ignore system-wide LDAP client configuraiton in /etc/ldap.conf
Date: Mon, 18 Jul 2022 11:41:30 +0000
Message-ID: <181937.c1187172187@nixpkgs.nixlore.dev>
In-Reply-To: <181937@nixpkgs.nixlore.dev>
References: <181937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181937#issuecomment-1187172187
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems a bit dodgy, but this might be a solution:

```
--- a/pkgs/development/libraries/openldap/default.nix
+++ b/pkgs/development/libraries/openldap/default.nix
@@ -97,7 +97,8 @@ stdenv.mkDerivation rec {
     "CC=${stdenv.cc.targetPrefix}cc"
     "STRIP="  # Disable install stripping as it breaks cross-compiling. We strip binaries anyway in fixupPhase.
     "prefix=${placeholder "out"}"
-    "sysconfdir=${placeholder "out"}/etc"
+    "sysconfdir=/etc"
+    "schemadir=${placeholder "out"}/share/schema"
     "systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
     # contrib modules require these
     "moduledir=${placeholder "out"}/lib/modules"
@@ -134,6 +135,7 @@ stdenv.mkDerivation rec {

   installFlags = [
     "prefix=${placeholder "out"}"
+    "sysconfdir=${placeholder "out"}/etc"
     "moduledir=${placeholder "out"}/lib/modules"
     "INSTALL=install"
   ];
```

plus corresponding changes to all the packages and tests that refer to `${pkgs.openldap}/etc/schema`. I'm just rebuilding a gazillion packages on my system from source, so I can check if that works properly... 🫠
