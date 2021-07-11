From: "John-Rodriguez-Git" <John-Rodriguez-Git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cinnamon Menu Editor - Properties, Edit Desktop File dont work
Date: Sun, 11 Jul 2021 19:16:53 +0000
Message-ID: <129946.c877848072@nixpkgs.nixlore.dev>
In-Reply-To: <129946@nixpkgs.nixlore.dev>
References: <129946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129946#issuecomment-877848072
X-GitHub-Login: John-Rodriguez-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin
I open cinnamon-menu-editor in Terminal, select an entry, click "Properties":
```
Traceback (most recent call last):
  File "/nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py", line 424, in <module>
    Main()
  File "/nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py", line 351, in __init__
    editor = LauncherEditor(self.orig_file, self.launcher_cb)
  File "/nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py", line 61, in __init__
    self.builder.add_from_file(self.ui_file)
gi.repository.GLib.Error: gtk-builder-error-quark: /nix/store/mcgfxmdqp7k0sg6jy91gwq9whii235g6-cinnamon-common-4.8.6/share/cinnamon/cinnamon-desktop-editor/launcher-editor.ui:70:1 Invalid object type 'XAppIconChooserButton' (6)
```
This is in the launcher-editor.ui :
```
                <child>
                  <object class="XAppIconChooserButton" id="icon-chooser">
                    <property name="visible">True</property>
                    <property name="can_focus">True</property>
                    <property name="receives_default">True</property>
                    <property name="halign">center</property>
                    <property name="valign">center</property>
                    <property name="icon_size">dialog</property>
                    <property name="icon">cinnamon-panel-launcher</property>
                  </object>
                </child>
```
https://projects.linuxmint.com/xapp/reference/XAppIconChooserButton.html
