From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] ocamlPackages.findlib: fail if createFindlibDestdir is used
Date: Wed, 26 May 2021 14:48:06 +0000
Message-ID: <124504.patch.5c5c8ad09eb1@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504/commits/5c5c8ad09eb11aa14cf809edac2eed27e34c5e16
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This notifies users of this feature that is has been removed with a
descriptive error message as opposed to installPhase failing with an
error message that was previously fixed by setting `createFindlibDestdir
= true`.

See #121991 for the motivation for removing this. In short running `mkdir`
as part of the shell hook fails if the store is mounted read only (as it
usually is in `nix-shell`). Additionally we risk writing to store when
we shouldn't (if the store happens to be mounted writable).
---
 .../manual/from_md/release-notes/rl-2111.section.xml  | 11 +++++++++++
 nixos/doc/manual/release-notes/rl-2111.section.md     |  4 ++++
 pkgs/development/tools/ocaml/findlib/default.nix      |  6 +++++-
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 2874039e3f0c..bbf98c091404 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -784,6 +784,17 @@
           this up.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The <literal>createFindlibDestdir</literal> feature of the
+          <literal>findlib</literal> setup hook has been removed in all
+          ocaml package sets as it broke
+          <literal>nix-shell -A</literal>. If you still need this,
+          you’ll have to create <literal>$OCAMLFIND_DESTDIR</literal>
+          manually in <literal>preInstall</literal> or similar from now
+          on.
+        </para>
+      </listitem>
     </itemizedlist>
   </section>
 </section>
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index fe7a7326a402..a477c13f2b15 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -200,3 +200,7 @@ pt-services.clipcat.enable).
 - The [networking.wireless.iwd](options.html#opt-networking.wireless.iwd.enable) module has a new [networking.wireless.iwd.settings](options.html#opt-networking.wireless.iwd.settings) option.
 
 - The [services.syncoid.enable](options.html#opt-services.syncoid.enable) module now properly drops ZFS permissions after usage. Before it delegated permissions to whole pools instead of datasets and didn't clean up after execution. You can manually look this up for your pools by running `zfs allow your-pool-name` and use `zfs unallow syncoid your-pool-name` to clean this up.
+
+- The `createFindlibDestdir` feature of the `findlib` setup hook has been removed in all
+  ocaml package sets as it broke `nix-shell -A`. If you still need this, you'll have to
+  create `$OCAMLFIND_DESTDIR` manually in `preInstall` or similar from now on.
diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index 2286c0945fcf..cf84ec607a1f 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -39,7 +39,11 @@ stdenv.mkDerivation rec {
         fi
         export OCAMLFIND_DESTDIR="''$out/lib/ocaml/${ocaml.version}/site-lib/"
         if test -n "''${createFindlibDestdir-}"; then
-          mkdir -p $OCAMLFIND_DESTDIR
+          echo "${placeholder "out"}:" \
+            "createFindlibDestdir is no longer supported by the findlib setup hook." \
+            "Instead create \$OCAMLFIND_DESTDIR manually in preInstall or similar." \
+            >&2
+          exit 100
         fi
     }
 
