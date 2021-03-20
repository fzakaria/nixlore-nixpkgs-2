From: "David Arnold" <dar@xoe.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Update doc/stdenv/stdenv.chapter.md
Date: Sat, 20 Mar 2021 01:28:20 +0000
Message-ID: <117001.patch.ffd25bd8e394@nixpkgs.nixlore.dev>
In-Reply-To: <117001@nixpkgs.nixlore.dev>
References: <117001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117001/commits/ffd25bd8e3941723eead8b509af53585dbe432e1
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 09f63cfa14e7..8e446737ea3d 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -172,7 +172,7 @@ let f(h, h + 1, i) = i + h
 
 Because of the bounds checks, the uncommon cases are `h = t` and `h + 2 = t`. In the former case, the motivation for `mapOffset` is that since its host and target platforms are the same, no transitive dependency of it should be able to “discover” an offset greater than its reduced target offsets. `mapOffset` effectively “squashes” all its transitive dependencies’ offsets so that none will ever be greater than the target offset of the original `h = t` package. In the other case, `h + 1` is skipped over between the host and target offsets. Instead of squashing the offsets, we need to “rip” them apart so no transitive dependencies’ offset is that one.
 
-_Remember, the big picture is that propagation must not introduce transitive dependencies involving platforms the depending derivation doesn't know. The offset bounds checking and definition of <function>mapOffset</function> together ensure that this is the case. Discovering a new offset is discovering a new platform, and since those platforms weren't in the derivation specification, they cannot be relevant. From a capability perspective, we can imagine that the host and target platforms of a package are the capabilities a package requires, and the depending package must provide the capability to the dependency._
+_Remember, the big picture is that propagation must not introduce transitive dependencies involving platforms the depending derivation doesn't know. The offset bounds implemented in `mapOffset` make sure of that. Discovering a new offset is discovering a new platform, and since those platforms weren't in the derivation specification, they cannot be relevant. From a capability perspective, we can imagine that the host and target platforms of a package are the capabilities a package requires, and the depending package must provide the capability to the dependency._
 
 ### Variables specifying dependencies
 #### `depsBuildBuild` {#var-stdenv-depsBuildBuild}
