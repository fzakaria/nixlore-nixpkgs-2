From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] maintainers: document expectations
Date: Sun, 20 Aug 2023 12:59:05 +0000
Message-ID: <250344.patch.34c2c3ecf1d8@nixpkgs.nixlore.dev>
In-Reply-To: <250344@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344/commits/34c2c3ecf1d8fa70d00de3b9e6038532fef493f8
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivated by https://discourse.nixos.org/t/where-did-you-get-stuck-in-the-nix-ecosystem-tell-me-your-story

Address the uncertainty around maintainers by defining what it
means, what are the expectations and power you get.
---
 maintainers/README.md | 45 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 5 deletions(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index e12881851925..fd0c015c7e05 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -1,10 +1,45 @@
 # Nixpkgs Maintainers
 
-The *Nixpkgs maintainers* are people who have assigned themselves to
-maintain specific individual packages. We encourage people who care
-about a package to assign themselves as a maintainer. When a pull
-request is made against a package, OfBorg will notify the appropriate
-maintainer(s).
+Unlike other packaging ecosystems, the maintainer doesn't have exclusive
+control over the packages and modules they maintain. This more fluid approach
+is one reason why we scale to so many packages.
+
+
+## Definition and role of the maintainer
+
+The main responsibility of a maintainer is to keep the packages they maintain
+in a functioning state, and keep up with updates. In order to do that, they
+are empowered to make decisions over the packages they maintain.
+
+By default, we expect committers to wait at least a week before merging
+changes on packages they are not maintaining. This should leave enough time
+for the maintainers to provide feedback. The only exception would be for tiny
+version bumps and security updates that could be merged faster.
+
+In case of conflict, the maintainer takes priority and is allowed to revert
+the changes. This can happen for example if the maintainer was on holiday.
+
+### How to become a maintainer
+
+We encourage people who care about a package to assign themselves as a
+maintainer. You don't require to have nixpkgs commit access to do so.
+
+In order to do so, add yourself to the
+[`maintainer-list.nix`](./maintainer-list.nix), and then to the desired
+package's `meta.maintainers` list, and send a PR with the changes.
+
+### How to lose maintainer status
+
+Maintainers that have become inactive for more than 3 months on a given
+package can be removed. This helps us keep an accurate view of what parts of
+nixpkgs are well maintained or not.
+
+The maintainer is welcome to come back at any time.
+
+### Tools for maintainers
+
+When a pull request is made against a package, OfBorg will notify the
+appropriate maintainer(s).
 
 ## Reviewing contributions
 
