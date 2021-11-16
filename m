From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtile: set PYTHONPATH before launching command
Date: Tue, 16 Nov 2021 18:40:48 +0000
Message-ID: <146290.patch.0c98cf473fe1@nixpkgs.nixlore.dev>
In-Reply-To: <146290@nixpkgs.nixlore.dev>
References: <146290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146290/commits/0c98cf473fe15ada1fbfc965740af076c3cc2dcf
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to allow subprocesses launched through qtile are
able to find the site-packages as well. Otherwise
`qtile check` which launches mypy will be unable to find
required modules
---
 .../window-managers/qtile/default.nix         | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
index c4a33628e131..4130e9fbf890 100644
--- a/pkgs/applications/window-managers/qtile/default.nix
+++ b/pkgs/applications/window-managers/qtile/default.nix
@@ -63,10 +63,20 @@ let
       maintainers = with maintainers; [ kamilchm ];
     };
   };
+
+  # restore qtile name
+  env = (python3.withPackages (ps: [ unwrapped ])).overrideAttrs (_: {
+    # otherwise will be exported as "env", this restores `nix search` behavior
+    name = "${unwrapped.pname}-${unwrapped.version}";
+    # export underlying qtile package
+    passthru = { inherit unwrapped; };
+  });
+
+  # allow for qtile subprocesses to also find site packages
+  wrapped = env.override({
+    makeWrapperArgs = [
+      "--suffix PYTHONPATH : $out/${python3.sitePackages}"
+    ];
+  });
 in
-(python3.withPackages (_: [ unwrapped ])).overrideAttrs (_: {
-  # otherwise will be exported as "env", this restores `nix search` behavior
-  name = "${unwrapped.pname}-${unwrapped.version}";
-  # export underlying qtile package
-  passthru = { inherit unwrapped; };
-})
+  wrapped
