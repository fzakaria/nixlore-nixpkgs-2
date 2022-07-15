From: "tljuniper" <48209000+tljuniper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/doc: test-driver: Note on skipTypeCheck with extraPythonPackages
Date: Fri, 15 Jul 2022 11:02:28 +0000
Message-ID: <181593.patch.1e061c1f07da@nixpkgs.nixlore.dev>
In-Reply-To: <181593@nixpkgs.nixlore.dev>
References: <181593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181593/commits/1e061c1f07dab03566631fa9c6ae8485e28a61cf
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/writing-nixos-tests.section.md   | 4 +++-
 .../from_md/development/writing-nixos-tests.section.xml       | 3 +++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index f4f4056ad988..da965ce09e36 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -362,7 +362,6 @@ with foo_running:
     ...  # Put `foo` through its paces
 ```
 
-
 `polling_condition` takes the following (optional) arguments:
 
 `seconds_interval`
@@ -407,6 +406,9 @@ import ./make-test-python.nix
 
   nodes = { };
 
+  # Type checking on extra packages doesn't work yet
+  skipTypeCheck = true;
+
   testScript = ''
     import numpy as np
     assert str(np.zeros(4) == "array([0., 0., 0., 0.])")
diff --git a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
index 46367bdd345d..7e4af0382906 100644
--- a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
+++ b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
@@ -680,6 +680,9 @@ import ./make-test-python.nix
 
   nodes = { };
 
+  # Type checking on extra packages doesn't work yet
+  skipTypeCheck = true;
+
   testScript = ''
     import numpy as np
     assert str(np.zeros(4) == &quot;array([0., 0., 0., 0.])&quot;)
