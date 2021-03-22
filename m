From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/testing-python: effectively disable line length check
Date: Mon, 22 Mar 2021 12:24:02 +0000
Message-ID: <117219.patch.34aa83b29200@nixpkgs.nixlore.dev>
In-Reply-To: <117219@nixpkgs.nixlore.dev>
References: <117219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117219/commits/34aa83b29200a086d9278422a7ed1d7af634cac2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

black imposes a very strict line length limit of 88 characters by
default and requires to break any lines longer than that. Since this
check is done on the output of code generation this has no real merit
over the actual source as the source is not a python file, but usually a
nix string in a nix expression.

Additionally we have a pretty powerful programming language to
_generate_ a test script by using string interpolation and other
capabilities we often utilize in the module system. With linting enabled
this becomes a chore since you have to e. g. worry about your lines not
getting too long without knowing in advance how long they are going to
be.
---
 nixos/lib/testing-python.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 6192be1cd053..d21ff1746de8 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -149,7 +149,11 @@ rec {
 
             echo -n "$testScript" > $out/test-script
             ${lib.optionalString (!skipLint) ''
-              ${python3Packages.black}/bin/black --check --diff $out/test-script
+              # set some large line length limit so we aren't
+              # hindered in string interpolation.
+              ${python3Packages.black}/bin/black \
+                --line-length 2147483647 \
+                --check --diff $out/test-script
             ''}
 
             ln -s ${testDriver}/bin/nixos-test-driver $out/bin/
