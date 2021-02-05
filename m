From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] lib.sources.{cutAt,pointAt}: assert type of path argument
Date: Fri, 05 Feb 2021 23:29:04 +0000
Message-ID: <112083.patch.940babeabec3@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083/commits/940babeabec399b87f161fdf0fa782f6af897421
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/sources.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/sources.nix b/lib/sources.nix
index f34120251d0b..b7303ac5682b 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -189,6 +189,7 @@ let
       #  ^ does not exist (resolves to /nix/store/foo.json)
   */
   pointAt = path: srcRaw:
+    assert typeOf path == "path";
     let
       orig = toSourceAttributes srcRaw;
       valid =
@@ -235,6 +236,7 @@ let
     path:
     # A sourcelike that determines which nodes will be included, starting at `path`
     srcRaw:
+    assert typeOf path == "path";
     let
       orig = toSourceAttributes srcRaw;
       valid =
