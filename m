From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] prefetch-npm-deps: skip bundled dependencies in v1 lockfiles
Date: Thu, 10 Nov 2022 03:40:19 +0000
Message-ID: <200470.patch.41d5035398bd@nixpkgs.nixlore.dev>
In-Reply-To: <200470@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470/commits/41d5035398bd43358b576faf0552d510cb8456a0
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-npm-deps/src/main.rs | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/build-support/node/fetch-npm-deps/src/main.rs b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
index 9ad1c3874206..5f1e0096d570 100644
--- a/pkgs/build-support/node/fetch-npm-deps/src/main.rs
+++ b/pkgs/build-support/node/fetch-npm-deps/src/main.rs
@@ -26,6 +26,8 @@ struct PackageLock {
 #[derive(Deserialize)]
 struct OldPackage {
     version: UrlOrString,
+    #[serde(default)]
+    bundled: bool,
     resolved: Option<UrlOrString>,
     integrity: Option<String>,
     dependencies: Option<HashMap<String, OldPackage>>,
@@ -61,6 +63,13 @@ fn to_new_packages(
     let mut new = HashMap::new();
 
     for (name, mut package) in old_packages {
+        // In some cases, a bundled dependency happens to have the same version as a non-bundled one, causing
+        // the bundled one without a URL to override the entry for the non-bundled instance, which prevents the
+        // dependency from being downloaded.
+        if package.bundled {
+            continue;
+        }
+
         if let UrlOrString::Url(v) = &package.version {
             for (scheme, host) in [
                 ("github", "github.com"),
@@ -404,6 +413,7 @@ mod tests {
                     version: UrlOrString::Url(Url::parse(
                         "github:mapbox/node-sqlite3#593c9d498be2510d286349134537e3bf89401c4a",
                     ).unwrap()),
+                    bundled: false,
                     resolved: None,
                     integrity: None,
                     dependencies: None,
