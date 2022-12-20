From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_xorg.xorgserver:_1.20.14_=E2=86=92_21.1.7?=
Date: Tue, 20 Dec 2022 07:00:59 +0000
Message-ID: <206805.c1358918312@nixpkgs.nixlore.dev>
In-Reply-To: <206805@nixpkgs.nixlore.dev>
References: <206805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206805#issuecomment-1358918312
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for helping out, could you share the resulting `xserver.config` file of your NixOS config?

I'm interested in how your config is being rendered in the following [`nixos/modules/services/x11/xserver.nix`](https://github.com/NixOS/nixpkgs/blob/3b1cb067325c9fd835354a0da1d8706b2f6d6048/nixos/modules/services/x11/xserver.nix#L782-L850) part:

```
782-        Section "ServerLayout"
783-          Identifier "Layout[all]"
784-        ${indent cfg.serverLayoutSection}
785:          # Reference the Screen sections for each driver.  This will
786-          # cause the X server to try each in turn.
787-          ${flip concatMapStrings (filter (d: d.display) cfg.drivers) (d: ''
788:            Screen "Screen-${d.name}[0]"
789-          '')}
790-        EndSection
791-
792:        # For each supported driver, add a "Device" and "Screen"
793-        # section.
794-        ${flip concatMapStrings cfg.drivers (driver: ''
795-
796-          Section "Device"
797-            Identifier "Device-${driver.name}[0]"
798-            Driver "${driver.driverName or driver.name}"
799-          ${indent cfg.deviceSection}
800-          ${indent (driver.deviceSection or "")}
801-          ${indent xrandrDeviceSection}
802-          EndSection
803-          ${optionalString driver.display ''
804-
805:            Section "Screen"
806:              Identifier "Screen-${driver.name}[0]"
807-              Device "Device-${driver.name}[0]"
808-              ${optionalString (cfg.monitorSection != "") ''
809-                Monitor "Monitor[0]"
810-              ''}
811-
812-            ${indent cfg.screenSection}
813-            ${indent (driver.screenSection or "")}
814-
815-              ${optionalString (cfg.defaultDepth != 0) ''
816-                DefaultDepth ${toString cfg.defaultDepth}
817-              ''}
[..]
```
