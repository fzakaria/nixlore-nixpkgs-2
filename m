From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checksec: remove sanitize check
Date: Wed, 18 Jan 2023 09:58:13 +0000
Message-ID: <211367.patch.b63f698924fa@nixpkgs.nixlore.dev>
In-Reply-To: <211367@nixpkgs.nixlore.dev>
References: <211367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211367/commits/b63f698924fa484941f8928b98c61127afdc386f
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sanitize check breaks the PATH set up by our wrapper, thus breaking
checksec.
---
 pkgs/os-specific/linux/checksec/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/checksec/default.nix b/pkgs/os-specific/linux/checksec/default.nix
index 1bdd4cf5f677..b83449008245 100644
--- a/pkgs/os-specific/linux/checksec/default.nix
+++ b/pkgs/os-specific/linux/checksec/default.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
       install checksec $out/bin
       substituteInPlace $out/bin/checksec --replace /lib/libc.so.6 ${glibc.out}/lib/libc.so.6
       substituteInPlace $out/bin/checksec --replace "/usr/bin/id -" "${coreutils}/bin/id -"
+      sed -i -e '/# sanitize/I,+1 d' $out/bin/checksec
       wrapProgram $out/bin/checksec \
         --prefix PATH : ${path}
     '';
