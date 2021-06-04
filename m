From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/manual: Add backport criteria
Date: Fri, 04 Jun 2021 16:17:32 +0000
Message-ID: <125701.patch.0a8c8049d9fc@nixpkgs.nixlore.dev>
In-Reply-To: <125701@nixpkgs.nixlore.dev>
References: <125701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125701/commits/0a8c8049d9fcdc210f9083408aa7e688b1720df4
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CONTRIBUTING.md                        |  3 ++-
 doc/contributing/submitting-changes.chapter.md | 11 +++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/.github/CONTRIBUTING.md b/.github/CONTRIBUTING.md
index cc1a6632ac4a..159b9f843480 100644
--- a/.github/CONTRIBUTING.md
+++ b/.github/CONTRIBUTING.md
@@ -65,7 +65,8 @@ Anything that does not cause user or downstream dependency regressions can be ba
 - New Packages / Modules
 - Security / Patch updates
 - Version updates which include new functionality (but no breaking changes)
-- Software which is always meant to be at it's latest. (E.g. `spotify`, `steam`, or `discord`)
+- Services which require a client to be up-to-date regardless. (E.g. `spotify`, `steam`, or `discord`)
+- Security critical applications (E.g. `firefox`)
 
 ## Generating 21.11 Release Notes
 
diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
index 0a465020092f..4c57d4977ed5 100644
--- a/doc/contributing/submitting-changes.chapter.md
+++ b/doc/contributing/submitting-changes.chapter.md
@@ -267,3 +267,14 @@ Other examples of reasons are:
 - Previously the build would fail due to, e.g., `getaddrinfo` not being defined
 - The previous download links were all broken
 - Crash when starting on some X11 systems
+
+#### Acceptable backport criteria
+
+The stable branch does have some changes which cannot be backported. Most notable are breaking changes. The desire is to have stable users be uninterrupted when updating packages.
+
+However, many changes are able to be backported, including:
+- New Packages / Modules
+- Security / Patch updates
+- Version updates which include new functionality (but no breaking changes)
+- Services which require a client to be up-to-date regardless. (E.g. `spotify`, `steam`, or `discord`)
+- Security critical applications (E.g. `firefox`)
