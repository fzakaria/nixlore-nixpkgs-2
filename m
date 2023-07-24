From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/42] CONTRIBUTING.md: Minor content updates based on reviews
Date: Mon, 24 Jul 2023 21:20:31 +0000
Message-ID: <245243.patch.237799aa8ecb@nixpkgs.nixlore.dev>
In-Reply-To: <245243@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243/commits/237799aa8ecb233e9a19e3d4f332cd1db04d1de0
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Contributing without a GitHub account
- Mention OfBorg
- nix.useSandbox -> nix.settings.sandbox
- nixpkgs-review is good for not just version updates

Co-authored-by: Rémi NICOLE <minijackson@users.noreply.github.com>
---
 CONTRIBUTING.md | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 933fb0e2efe2..48bab29c589e 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -3,7 +3,9 @@
 This document is for people wanting to contribute to the implementation of Nixpkgs.
 This involves interacting with implementation changes that are proposed using [GitHub](https://github.com/) [pull requests](https://docs.github.com/pull-requests) to the [Nixpkgs](https://github.com/nixos/nixpkgs/) repository (which you're in right now).
 
-As such, a GitHub account is required, which you can sign up for [here](https://github.com/signup).
+As such, a GitHub account is recommended, which you can sign up for [here](https://github.com/signup).
+See [here](https://discourse.nixos.org/t/about-the-patches-category/477) for how to contribute without a GitHub account.
+
 Additionally this document assumes that you already know how to use GitHub and Git.
 If that's not the case, we recommend learning about it first [here](https://docs.github.com/en/get-started/quickstart/hello-world).
 
@@ -91,6 +93,9 @@ This section describes in some detail how changes can be made and proposed with
 7. Respond to review comments, potential CI failures and potential merge conflicts by updating the pull request.
    Always keep the pull request in a mergeable state.
 
+   The custom [OfBorg](https://github.com/NixOS/ofborg) CI system will perform various checks to help ensure code quality, whose results you can see at the bottom of the pull request.
+   See [the OfBorg Readme](https://github.com/NixOS/ofborg#readme) for more details.
+
    - To add new commits, repeat steps 3-4 and push the result using
      ```
      git push
@@ -133,7 +138,7 @@ Depending if you use NixOS or other platforms you can use one of the following m
 - **Globally enable sandboxing on NixOS**: add the following to `configuration.nix`
 
   ```nix
-  nix.useSandbox = true;
+  nix.settings.sandbox = true;
   ```
 
 - **Globally enable sandboxing on non-NixOS platforms**: add the following to: `/etc/nix/nix.conf`
@@ -152,7 +157,7 @@ Packages with automated tests are much more likely to be merged in a timely fash
 
 #### Tested compilation of all pkgs that depend on this change using `nixpkgs-review`
 
-If you are updating a package’s version, you can use `nixpkgs-review` to make sure all packages that depend on the updated package still compile correctly. The `nixpkgs-review` utility can look for and build all dependencies either based on uncommitted changes with the `wip` option or specifying a GitHub pull request number.
+If you are modifying a package, you can use `nixpkgs-review` to make sure all packages that depend on the updated package still compile correctly. The `nixpkgs-review` utility can look for and build all dependencies either based on uncommitted changes with the `wip` option or specifying a GitHub pull request number.
 
 Review changes from pull request number 12345:
 
