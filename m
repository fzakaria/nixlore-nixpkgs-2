From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] dockerTools: add entry in the breaking change section of the 22.11 release note
Date: Tue, 16 Aug 2022 14:49:19 +0000
Message-ID: <186975.patch.0c4110a39142@nixpkgs.nixlore.dev>
In-Reply-To: <186975@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975/commits/0c4110a391428d7e1afed25d5ef7a53f95e804bd
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml | 46 +++++++++++++++++++
 .../manual/release-notes/rl-2211.section.md   | 34 ++++++++++++++
 2 files changed, 80 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 383c9d8a04cd..28833a2870c6 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -292,6 +292,52 @@
           <literal>cosigned</literal> binary anymore.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          The
+          <link xlink:href="https://nixos.org/manual/nixpkgs/stable/#ssec-pkgs-dockerTools-fetchFromRegistry"><literal>pkgs.dockerTools.pullImage</literal></link>
+          function drop support for <literal>arch</literal> and
+          <literal>os</literal> parameters in favor of Nixpkgs cross
+          compilation. One way to migrate is to change
+          <literal>pkgs.dockerTools.pullImage</literal> to
+          <literal>pkgs.pkgsCross.&lt;platform&gt;.dockerTools.pullImage</literal>
+          where <literal>&lt;platform&gt;</literal> corresponds to the
+          correct parameters used before as in the example below.
+        </para>
+        <para>
+          Before
+        </para>
+        <programlisting language="bash">
+{
+  myDockerImage = pkgs.dockerTools.pullImage {
+    imageName = &quot;nixos/nix&quot;;
+    imageDigest =
+      &quot;sha256:20d9485b25ecfd89204e843a962c1bd70e9cc6858d65d7f5fadc340246e2116b&quot;;
+    sha256 = &quot;0mqjy3zq2v6rrhizgb9nvhczl87lcfphq9601wcprdika2jz7qh8&quot;;
+    os = &quot;linux&quot;;
+    arch = &quot;amd64&quot;;
+  };
+}
+</programlisting>
+        <para>
+          After
+        </para>
+        <programlisting language="bash">
+{
+  myDockerImage = pkgs.pkgsCross.armv7l-hf-multiplatform.dockerTools.pullImage {
+    imageName = &quot;docker.io/library/busybox&quot;;
+    imageDigest = &quot;sha256:ef320ff10026a50cf5f0213d35537ce0041ac1d96e9b7800bafd8bc9eff6c693&quot;;
+    sha256 = &quot;sha256-9T6tP/xnZwaTH+qkbkVuXhCk+qZGE3WBY8T+Ug4qCmc=&quot;;
+  };
+}
+</programlisting>
+        <para>
+          For more information on how to obtain <literal>pkgs</literal>
+          for any combinations of parameters, see
+          <link xlink:href="https://nixos.org/guides/cross-compilation.html">the
+          official nix guide about cross compilation</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           riak package removed along with
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 53daf9544634..e379f1d0b812 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -111,6 +111,40 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `pkgs.cosign` does not provide the `cosigned` binary anymore.
 
+- The [`pkgs.dockerTools.pullImage`](https://nixos.org/manual/nixpkgs/stable/#ssec-pkgs-dockerTools-fetchFromRegistry) function drop support
+  for `arch` and `os` parameters in favor of Nixpkgs cross compilation. One way to migrate is to change `pkgs.dockerTools.pullImage` to
+  `pkgs.pkgsCross.<platform>.dockerTools.pullImage` where `<platform>` corresponds to the correct parameters used before as in the example below.
+
+  Before
+
+  ```nix
+  {
+    myDockerImage = pkgs.dockerTools.pullImage {
+      imageName = "nixos/nix";
+      imageDigest =
+        "sha256:20d9485b25ecfd89204e843a962c1bd70e9cc6858d65d7f5fadc340246e2116b";
+      sha256 = "0mqjy3zq2v6rrhizgb9nvhczl87lcfphq9601wcprdika2jz7qh8";
+      os = "linux";
+      arch = "amd64";
+    };
+  }
+  ```
+
+  After
+
+  ```nix
+  {
+    myDockerImage = pkgs.pkgsCross.armv7l-hf-multiplatform.dockerTools.pullImage {
+      imageName = "docker.io/library/busybox";
+      imageDigest = "sha256:ef320ff10026a50cf5f0213d35537ce0041ac1d96e9b7800bafd8bc9eff6c693";
+      sha256 = "sha256-9T6tP/xnZwaTH+qkbkVuXhCk+qZGE3WBY8T+Ug4qCmc=";
+    };
+  }
+  ```
+
+  For more information on how to obtain `pkgs` for any combinations of parameters,
+  see [the official nix guide about cross compilation](https://nixos.org/guides/cross-compilation.html).
+
 - riak package removed along with `services.riak` module, due to lack of maintainer to update the package.
 
 - xow package removed along with the `hardware.xow` module, due to the project being deprecated in favor of `xone`,  which is available via the `hardware.xone` module.
