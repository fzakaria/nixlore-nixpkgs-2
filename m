From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update doc/contributing/contributing-to-documentation.chapter.md
Date: Tue, 20 Sep 2022 10:25:53 +0000
Message-ID: <192058.patch.b184aeda7f59@nixpkgs.nixlore.dev>
In-Reply-To: <192058@nixpkgs.nixlore.dev>
References: <192058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192058/commits/b184aeda7f59c69b3c3973d5550326b3c42d6ac0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 .../contributing-to-documentation.chapter.md  | 32 ++++++++-----------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
index 698bc63daf1c..ba5990f96a30 100644
--- a/doc/contributing/contributing-to-documentation.chapter.md
+++ b/doc/contributing/contributing-to-documentation.chapter.md
@@ -126,28 +126,22 @@ For contributing to the legacy parts, please see [DocBook: The Definitive Guide]
 Diagrams are provided to contextualize the amount of information and processes
 into something more visual.
 
-The diagrams are generated using [Plantuml][plantuml website] and the sources
-are available in this repository, in `doc/diagrams`. Find plethora of examples
-and documentation also on the [Plantuml][plantuml website].
+The diagrams in this manual are generated using [Plantuml].
+Their sources are available in [`/doc/diagrams`][diagrams].
 
-The procedure to submit changes for these diagrams follow the usual process with
-Github pull-requests including the relevant changes except that pull-requests
-must include a link to the updated diagram using the web interface from
-[Plantuml][plantuml web interface website] or [Planttext][planttext website] so
-we can visually review the new changes.
+Currently there is no automated process to render images from those sources and include them in the manual.
+Therefore, rendered images have to be added and updated by hand.
 
-To render diagrams locally use
+When making a pull request to change a diagram, to ease review, please provide a link to a rendering of the updated diagram in the pull request description.
+Generate a link with the [Plantuml web interface] or [Planttext].
 
-```shell
-nix-shell '<nixpkgs>' --pure -p plantuml --run "plantuml path/to/diagram.plantuml"
-```
+[diagrams]: https://github.com/NixOS/nixpkgs/tree/master/doc/diagrams
+[Plantuml]: https://plantuml.com/
+[Plantuml web interface]: https://www.plantuml.com/plantuml/
+[Planttext]: https://planttext.com/
 
-Or if you're using flake
+To render diagrams locally, run the following command in your copy of the `nixpkgs` Git repository:
 
+```shell
+nix-shell '<nixpkgs>' --pure -p plantuml --run "plantuml doc/diagrams/*.plantuml"
 ```
-nix run nixpkgs#plantuml path/to/diagram.plantuml
-```
-
-[plantuml website]: https://plantuml.com/
-[plantuml web interface website]: https://www.plantuml.com/plantuml/
-[planttext website]: https://planttext.com/
