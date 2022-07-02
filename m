From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgbackup: fix env vars not being passed verbatim in job wrappers
Date: Sat, 02 Jul 2022 11:53:58 +0000
Message-ID: <179899.patch.920bfda35134@nixpkgs.nixlore.dev>
In-Reply-To: <179899@nixpkgs.nixlore.dev>
References: <179899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179899/commits/920bfda35134b7329eea2cb79846d0f2133e36cf
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like in the borg-job systemd service, env var values are now passed
verbatim to the borg process.
Previously, the var values were evaluated as bash double quoted strings.
---
 .../doc/manual/from_md/release-notes/rl-2211.section.xml | 9 +++++++++
 nixos/doc/manual/release-notes/rl-2211.section.md        | 2 ++
 nixos/modules/services/backup/borgbackup.nix             | 2 +-
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 8b79b09a8b38..525f960d7ac5 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -1753,6 +1753,15 @@ services.github-runner.serviceOverrides.SupplementaryGroups = [
           result, they will be garbage collected more often.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <literal>services.borgbackup</literal>: In the borg job
+          wrapper, environment variables are now passed verbatim to the
+          borg process, so that its process environment is the same as
+          in the systemd service. Previously, vars were expanded in the
+          Nix build environment for the job wrapper.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 6d0bc1197768..fd19180ccb3c 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -551,4 +551,6 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
 
 - `haskellPackages.callHackage` and `haskellPackages.callCabal2nix` (and related functions) no longer keep a reference to the `cabal2nix` call used to generate them. As a result, they will be garbage collected more often.
 
+- `services.borgbackup`: In the borg job wrapper, environment variables are now passed verbatim to the borg process, so that its process environment is the same as in the systemd service. Previously, vars were expanded in the Nix build environment for the job wrapper.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 7b29eb41e72a..5acb15134c14 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -119,7 +119,7 @@ let
       nativeBuildInputs = [ pkgs.makeWrapper ];
     } (with lib; ''
       makeWrapper "${original}" "$out/bin/${name}" \
-        ${concatStringsSep " \\\n " (mapAttrsToList (name: value: ''--set ${name} "${value}"'') set)}
+        ${concatStringsSep " \\\n " (mapAttrsToList (name: value: "--set ${name} ${escapeShellArg value}") set)}
     '');
 
   mkBorgWrapper = name: cfg: mkWrapperDrv {
