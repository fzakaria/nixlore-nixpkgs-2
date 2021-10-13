From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] orca: move python dependencies to pythonPath
Date: Wed, 13 Oct 2021 15:50:42 +0000
Message-ID: <141533.patch.ab9bbad9ea45@nixpkgs.nixlore.dev>
In-Reply-To: <141533@nixpkgs.nixlore.dev>
References: <141533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141533/commits/ab9bbad9ea45608591a431301fe3bdc603fe2874
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is deprecated but otherwise wrapPython adds everything that is propagated, including dev outputs, to program_PATH, which ends up in the wrapper.
---
 pkgs/applications/misc/orca/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
index f8facbe01fa0..fe739cb581a3 100644
--- a/pkgs/applications/misc/orca/default.nix
+++ b/pkgs/applications/misc/orca/default.nix
@@ -65,7 +65,7 @@ buildPythonApplication rec {
     gobject-introspection
   ];
 
-  propagatedBuildInputs = [
+  pythonPath = [
     pygobject3
     pyatspi
     dbus-python
