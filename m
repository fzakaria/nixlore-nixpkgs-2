From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] submitting-changes.chapter.md: add rules of thumb for master/staging targets
Date: Wed, 15 Sep 2021 20:37:15 +0000
Message-ID: <138052.patch.816a7688b402@nixpkgs.nixlore.dev>
In-Reply-To: <138052@nixpkgs.nixlore.dev>
References: <138052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138052/commits/816a7688b402e4fbeec89b15643d330aea4aa587
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's start from a simple guidelines what is ok for `master` and what
is too big. We can add more rationale and special cases in next iterations.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 doc/contributing/submitting-changes.chapter.md | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/doc/contributing/submitting-changes.chapter.md b/doc/contributing/submitting-changes.chapter.md
index 221ba3006194..4a7ab367093a 100644
--- a/doc/contributing/submitting-changes.chapter.md
+++ b/doc/contributing/submitting-changes.chapter.md
@@ -234,6 +234,19 @@ digraph {
 
 The `master` branch is the main development branch. It should only see non-breaking commits that do not cause mass rebuilds.
 
+What is a mass rebuild? It's an update that takes Hydra build infrastructure long time to process (a few days).
+
+Here are rules of thumb that should help you decide if a change is reasonable for `master` branch:
+
+- Small update that rebuilds under 100 dependent packages unlikely to break users' systems. Examples are leaf package updates.
+- Important update of heavyweight leaf package like `chromium` or `firefox`
+- Important update with rebuild count less than 1000 dependent packages. Batch close to 1000 should not contain heavyweight packages like `chromium` or `firefox`.
+- Kernel updates
+- Urgent security fixes
+
+Otherwise consider `staging` branch or project-specific branches where appropriate (see project-specific documentation).
+Good example is a change to `stdenv` package like `gmp` or `bash`.
+
 ### Staging branch {#submitting-changes-staging-branch}
 
 The `staging` branch is a development branch where mass-rebuilds go. It should only see non-breaking mass-rebuild commits. That means it is not to be used for testing, and changes must have been well tested already. If the branch is already in a broken state, please refrain from adding extra new breakages.
