From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mips64-linux: declare it an n32 ABI target
Date: Wed, 14 Jun 2023 19:46:01 +0000
Message-ID: <237815.patch.5acf9bb66aa0@nixpkgs.nixlore.dev>
In-Reply-To: <237815@nixpkgs.nixlore.dev>
References: <237815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237815/commits/5acf9bb66aa03348b329fe92a238fcf21c84aa56
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    Without the change build on mips64-unknown-linux-gnu fails as:

        $ nix-build -A buildPackages.gcc12 --argstr crossSystem mips64-linux

        In file included from ...-glibc-mips64-unknown-linux-gnu-2.37-8-dev/include/bits/stat.h:25,
                         from ...-glibc-mips64-unknown-linux-gnu-2.37-8-dev/include/fcntl.h:78,
                         from ../../../../gcc-12.3.0/libsanitizer/sanitizer_common/sanitizer_linux.cpp:55:
        ...-glibc-mips64-unknown-linux-gnu-2.37-8-dev/include/bits/struct_stat.h:190:8: error: redefinition of 'struct stat64'
          190 | struct stat64
              |        ^~~~~~
---
 lib/systems/parse.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 6eb4f27cc519..e083c824d454 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -474,6 +474,8 @@ rec {
             else abis.gnueabi
           # Default ppc64 BE to ELFv2
           else if isPower64 parsed && isBigEndian parsed then abis.gnuabielfv2
+          # gcc default mips64-unknown-linux-gnu to n32 ABI, not 64-bit ABI.
+          else if isMips64 parsed then abis.gnuabin32
           else abis.gnu
         else                     abis.unknown;
     };
