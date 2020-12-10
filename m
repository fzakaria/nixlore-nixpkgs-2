From: "Niklaus Giger" <niklaus.giger@member.fsf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Ran prettier for Eclipse CommonMark. Fixed index
Date: Thu, 10 Dec 2020 10:36:29 +0000
Message-ID: <106532.patch.a0e63a3c8abe@nixpkgs.nixlore.dev>
In-Reply-To: <106532@nixpkgs.nixlore.dev>
References: <106532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106532/commits/a0e63a3c8abe6211752999e37033b933eb0036df
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/packages/eclipse.section.md | 51 ++++--------------------
 doc/builders/packages/index.xml          |  2 +-
 2 files changed, 8 insertions(+), 45 deletions(-)

diff --git a/doc/builders/packages/eclipse.section.md b/doc/builders/packages/eclipse.section.md
index 6f413cbced07..faabb1884501 100644
--- a/doc/builders/packages/eclipse.section.md
+++ b/doc/builders/packages/eclipse.section.md
@@ -1,37 +1,16 @@
 # Eclipse {#sec-eclipse}
 
-The Nix expressions related to the Eclipse platform and IDE are in
-[`pkgs/applications/editors/eclipse`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/eclipse).
+The Nix expressions related to the Eclipse platform and IDE are in [`pkgs/applications/editors/eclipse`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/eclipse).
 
-Nixpkgs provides a number of packages that will install Eclipse in its
-various forms. These range from the bare-bones Eclipse Platform to the
-more fully featured Eclipse SDK or Scala-IDE packages and multiple
-version are often available. It is possible to list available Eclipse
-packages by issuing the command:
+Nixpkgs provides a number of packages that will install Eclipse in its various forms. These range from the bare-bones Eclipse Platform to the more fully featured Eclipse SDK or Scala-IDE packages and multiple version are often available. It is possible to list available Eclipse packages by issuing the command:
 
 ```ShellSession
 $ nix-env -f '<nixpkgs>' -qaP -A eclipses --description
 ```
 
-Once an Eclipse variant is installed it can be run using the `eclipse`
-command, as expected. From within Eclipse it is then possible to install
-plugins in the usual manner by either manually specifying an Eclipse
-update site or by installing the Marketplace Client plugin and using it
-to discover and install other plugins. This installation method provides
-an Eclipse installation that closely resemble a manually installed
-Eclipse.
+Once an Eclipse variant is installed it can be run using the `eclipse` command, as expected. From within Eclipse it is then possible to install plugins in the usual manner by either manually specifying an Eclipse update site or by installing the Marketplace Client plugin and using it to discover and install other plugins. This installation method provides an Eclipse installation that closely resemble a manually installed Eclipse.
 
-If you prefer to install plugins in a more declarative manner then
-Nixpkgs also offer a number of Eclipse plugins that can be installed in
-an *Eclipse environment*. This type of environment is created using the
-function `eclipseWithPlugins` found inside the `nixpkgs.eclipses`
-attribute set. This function takes as argument
-`{ eclipse, plugins ? [], jvmArgs ? [] }` where `eclipse` is a one of
-the Eclipse packages described above, `plugins` is a list of plugin
-derivations, and `jvmArgs` is a list of arguments given to the JVM
-running the Eclipse. For example, say you wish to install the latest
-Eclipse Platform with the popular Eclipse Color Theme plugin and also
-allow Eclipse to use more RAM. You could then add
+If you prefer to install plugins in a more declarative manner then Nixpkgs also offer a number of Eclipse plugins that can be installed in an _Eclipse environment_. This type of environment is created using the function `eclipseWithPlugins` found inside the `nixpkgs.eclipses` attribute set. This function takes as argument `{ eclipse, plugins ? [], jvmArgs ? [] }` where `eclipse` is a one of the Eclipse packages described above, `plugins` is a list of plugin derivations, and `jvmArgs` is a list of arguments given to the JVM running the Eclipse. For example, say you wish to install the latest Eclipse Platform with the popular Eclipse Color Theme plugin and also allow Eclipse to use more RAM. You could then add
 
 ```nix
 packageOverrides = pkgs: {
@@ -43,31 +22,15 @@ packageOverrides = pkgs: {
 }
 ```
 
-to your Nixpkgs configuration (`~/.config/nixpkgs/config.nix`) and
-install it by running `nix-env -f '<nixpkgs>' -iA myEclipse` and
-afterward run Eclipse as usual. It is possible to find out which plugins
-are available for installation using `eclipseWithPlugins` by running
+to your Nixpkgs configuration (`~/.config/nixpkgs/config.nix`) and install it by running `nix-env -f '<nixpkgs>' -iA myEclipse` and afterward run Eclipse as usual. It is possible to find out which plugins are available for installation using `eclipseWithPlugins` by running
 
 ```ShellSession
 $ nix-env -f '<nixpkgs>' -qaP -A eclipses.plugins --description
 ```
 
-If there is a need to install plugins that are not available in Nixpkgs
-then it may be possible to define these plugins outside Nixpkgs using
-the `buildEclipseUpdateSite` and `buildEclipsePlugin` functions found in
-the `nixpkgs.eclipses.plugins` attribute set. Use the
-`buildEclipseUpdateSite` function to install a plugin distributed as an
-Eclipse update site. This function takes `{ name, src }` as argument
-where `src` indicates the Eclipse update site archive. All Eclipse
-features and plugins within the downloaded update site will be
-installed. When an update site archive is not available then the
-`buildEclipsePlugin` function can be used to install a plugin that
-consists of a pair of feature and plugin JARs. This function takes an
-argument `{ name, srcFeature, srcPlugin }` where `srcFeature` and
-`srcPlugin` are the feature and plugin JARs, respectively.
+If there is a need to install plugins that are not available in Nixpkgs then it may be possible to define these plugins outside Nixpkgs using the `buildEclipseUpdateSite` and `buildEclipsePlugin` functions found in the `nixpkgs.eclipses.plugins` attribute set. Use the `buildEclipseUpdateSite` function to install a plugin distributed as an Eclipse update site. This function takes `{ name, src }` as argument where `src` indicates the Eclipse update site archive. All Eclipse features and plugins within the downloaded update site will be installed. When an update site archive is not available then the `buildEclipsePlugin` function can be used to install a plugin that consists of a pair of feature and plugin JARs. This function takes an argument `{ name, srcFeature, srcPlugin }` where `srcFeature` and `srcPlugin` are the feature and plugin JARs, respectively.
 
-Expanding the previous example with two plugins using the above
-functions we have
+Expanding the previous example with two plugins using the above functions we have
 
 ```nix
 packageOverrides = pkgs: {
diff --git a/doc/builders/packages/index.xml b/doc/builders/packages/index.xml
index e4f8a1d3120e..fac82180b260 100644
--- a/doc/builders/packages/index.xml
+++ b/doc/builders/packages/index.xml
@@ -7,7 +7,7 @@
  </para>
  <xi:include href="citrix.xml" />
  <xi:include href="dlib.xml" />
- <xi:include href="eclipse.xml" />
+ <xi:include href="eclipse.section.xml" />
  <xi:include href="elm.section.xml" />
  <xi:include href="emacs.section.xml" />
  <xi:include href="firefox.section.xml" />
