From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Improve error handling
Date: Mon, 04 Jan 2021 18:41:34 +0000
Message-ID: <108414.patch.ed6ea6649541@nixpkgs.nixlore.dev>
In-Reply-To: <108414@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414/commits/ed6ea66495412942932df91a7e82ccb55db33520
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Andreas Rammhold <andreas@rammhold.de>
---
 pkgs/desktops/gnome-3/extensions/update-extensions.py | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
index 1f88c85adade..316df142a1b1 100755
--- a/pkgs/desktops/gnome-3/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome-3/extensions/update-extensions.py
@@ -198,7 +198,10 @@ def fetch_extensions() -> List[Dict[str, Any]]:
                         f"\tThis page only has {responseLength} entries, so it must be the last one."
                     )
                     break
-        except urllib.error.HTTPError:
+        except urllib.error.HTTPError as e:
+             if e.status != 404:
+                 raise
+             break
             # Assume this error is a 404. We hit the last page; we're done.
             break
 
