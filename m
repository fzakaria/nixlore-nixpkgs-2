From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/foliate: add ebook reader module
Date: Mon, 27 Jun 2022 21:43:30 +0000
Message-ID: <179387.patch.430f4a1931ea@nixpkgs.nixlore.dev>
In-Reply-To: <179387@nixpkgs.nixlore.dev>
References: <179387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179387/commits/430f4a1931ea1abe4e7b9d3aca51a59cf3172afe
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |  8 +++
 .../manual/release-notes/rl-2211.section.md   |  4 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/foliate.nix            | 59 +++++++++++++++++++
 nixos/tests/foliate.nix                       | 42 +++++++++++++
 5 files changed, 114 insertions(+)
 create mode 100644 nixos/modules/programs/foliate.nix
 create mode 100644 nixos/tests/foliate.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 2aa88d4bd93d..16a61fc58a56 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -324,6 +324,14 @@
           Add udev rules for the Teensy family of microcontrollers.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          There is a new module for the
+          <link xlink:href="https://johnfactotum.github.io/foliate/">Foliate</link>
+          eBook viewer under the <literal>programs.foliate</literal>
+          NixOS options.
+        </para>
+      </listitem>
       <listitem>
         <para>
           There is a new module for the <literal>thunar</literal>
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 15c95c9206b2..f637ef50a550 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -121,6 +121,10 @@ Use `configure.packages` instead.
 
 - Add udev rules for the Teensy family of microcontrollers.
 
+- There is a new module
+for the [Foliate](https://johnfactotum.github.io/foliate/)
+eBook viewer under the `programs.foliate` NixOS options.
+
 - There is a new module for the `thunar` program (the Xfce file manager), which depends on the `xfconf` dbus service, and also has a dbus service and a systemd unit. The option `services.xserver.desktopManager.xfce.thunarPlugins` has been renamed to `programs.thunar.plugins`, and in a future release it may be removed.
 
 - There is a new module for the `xfconf` program (the Xfce configuration storage system), which has a dbus service.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 034d6ba1f582..18aa11b150a0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -157,6 +157,7 @@
   ./programs/fish.nix
   ./programs/flashrom.nix
   ./programs/flexoptix-app.nix
+  ./programs/foliate.nix
   ./programs/freetds.nix
   ./programs/fuse.nix
   ./programs/gamemode.nix
diff --git a/nixos/modules/programs/foliate.nix b/nixos/modules/programs/foliate.nix
new file mode 100644
index 000000000000..afd81d3801b6
--- /dev/null
+++ b/nixos/modules/programs/foliate.nix
@@ -0,0 +1,59 @@
+{ lib, pkgs, config, ... }:
+
+with lib; {
+  options.programs.foliate = {
+    enable = mkEnableOption "Foliate - A simple and modern eBook reader.";
+
+    extraConfig = mkOption {
+      description = "Additional options to put verbatim into Foliate's config file.";
+      type = types.lines;
+      default = ''
+        [com/github/johnfactotum/Foliate]
+      '';
+      example = ''
+        [com/github/johnfactotum/Foliate]
+        # Choose between: location, percentage, time-left-book, time-left-section, section-name
+        footer-left='location'
+        footer-right='section-name'
+
+        [com/github/johnfactotum/Foliate/view]
+        # Dark theme
+        bg-color='#000000'
+        fg-color='#FFFFFF'
+        link-color='#00FFFF'
+
+        # Choose between: auto, scrolled, continuous, single
+        layout='continuous'
+
+        # Any integer >= 0
+        margin=0
+
+        # Between 1.0 and 3.0
+        spacing=1.0
+
+        # Uncomment to set a custom font and font size:
+        # font='Fira Code 16'
+      '';
+    };
+  };
+  config = lib.mkIf config.programs.foliate.enable {
+    environment.systemPackages = [ pkgs.foliate ];
+
+    programs.dconf.enable = true;
+    programs.dconf.packages = [
+      (pkgs.writeTextFile {
+        name = "dconf-user-profile";
+        destination = "/etc/dconf/profile/user";
+        text = ''
+          user-db:user
+          system-db:site
+        '';
+      })
+      (pkgs.writeTextFile {
+        name = "dconf-foliate-settings";
+        destination = "/etc/dconf/db/site.d/00_foliate_settings";
+        text = config.programs.foliate.extraConfig;
+      })
+    ];
+  };
+}
diff --git a/nixos/tests/foliate.nix b/nixos/tests/foliate.nix
new file mode 100644
index 000000000000..5a69fac3510e
--- /dev/null
+++ b/nixos/tests/foliate.nix
@@ -0,0 +1,42 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "foliate";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ kamadorueda ];
+  };
+
+  nodes.machine = { ... }: {
+    imports = [ ./common/x11.nix ];
+    config.programs.foliate = {
+      enable = true;
+      extraConfig = ''
+        [com/github/johnfactotum/Foliate]
+        footer-left='location'
+        footer-right='section-name'
+
+        [com/github/johnfactotum/Foliate/view]
+        bg-color='#000000'
+        fg-color='#FFFFFF'
+        link-color='#00FFFF'
+        layout='continuous'
+        margin=0
+        spacing=1.0
+      '';
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_x()
+    machine.succeed("foliate --version")
+
+    machine.copy_from_vm("/etc/dconf/profile/foliate")
+    with open(machine.out_dir / "foliate") as file:
+        content = file.read()
+        assert "user-db:user" in content
+
+    machine.copy_from_vm("/etc/dconf/db/foliate.d/00-nixos-settings")
+    with open(machine.out_dir / "00-nixos-settings") as file:
+        content = file.read()
+        assert "[com/github/johnfactotum/Foliate/view]" in content
+  '';
+})
