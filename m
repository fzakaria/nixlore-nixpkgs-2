From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/emacs: Remove some confusing absolute paths from the documentation
Date: Tue, 20 Sep 2022 06:47:01 +0000
Message-ID: <192019.patch.b47e3c8f6d20@nixpkgs.nixlore.dev>
In-Reply-To: <192019@nixpkgs.nixlore.dev>
References: <192019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192019/commits/b47e3c8f6d208d8a8d458b99357c04490500f797
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were some absolute paths used in the manual. Apart from being a
bad practice, they are also confusing, especially the
`services.emacs.package` definition at "Running Emacs as a service"
section. Remove those confusing paths.
---
 nixos/modules/services/editors/emacs.xml | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/editors/emacs.xml b/nixos/modules/services/editors/emacs.xml
index fd99ee9442c9..9f648da1b4cd 100644
--- a/nixos/modules/services/editors/emacs.xml
+++ b/nixos/modules/services/editors/emacs.xml
@@ -264,7 +264,9 @@ nix-env -f "<nixpkgs>" -qaP -A emacs.pkgs.orgPackages
 
    <para>
     If you are on NixOS, you can install this particular Emacs for all users by
-    adding it to the list of system packages (see
+    putting the <literal>emacs.nix</literal> file in
+    <literal>/etc/nixos</literal> and adding it to the list of system packages
+    (see
     <xref linkend="sec-declarative-package-mgmt" />). Simply modify your file
     <filename>configuration.nix</filename> to make it contain:
     <example xml:id="module-services-emacs-configuration-nix">
@@ -273,7 +275,7 @@ nix-env -f "<nixpkgs>" -qaP -A emacs.pkgs.orgPackages
 {
  environment.systemPackages = [
    # [...]
-   (import /path/to/emacs.nix { inherit pkgs; })
+   (import ./emacs.nix { inherit pkgs; })
   ];
 }
 ]]></programlisting>
@@ -292,7 +294,8 @@ https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides
 
    <para>
     If you are not on NixOS or want to install this particular Emacs only for
-    yourself, you can do so by adding it to your
+    yourself, you can do so by putting <literal>emacs.nix</literal> in
+    <literal>~/.config/nixpkgs</literal> and adding it to your
     <filename>~/.config/nixpkgs/config.nix</filename> (see
     <link xlink:href="https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides">Nixpkgs
     manual</link>):
@@ -301,7 +304,7 @@ https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides
 <programlisting><![CDATA[
 {
   packageOverrides = super: let self = super.pkgs; in {
-    myemacs = import /path/to/emacs.nix { pkgs = self; };
+    myemacs = import ./emacs.nix { pkgs = self; };
   };
 }
 ]]></programlisting>
@@ -376,7 +379,6 @@ in [...]
     daemon, add the following to your <filename>configuration.nix</filename>:
 <programlisting>
 <xref linkend="opt-services.emacs.enable"/> = true;
-<xref linkend="opt-services.emacs.package"/> = import /home/cassou/.emacs.d { pkgs = pkgs; };
 </programlisting>
    </para>
 
