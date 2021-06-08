From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrdp configuration cannot easily get access to xsession start scripts
Date: Tue, 08 Jun 2021 20:15:01 +0000
Message-ID: <126265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126265
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I have a NixOS 21.05 VM running atop Hyper-V and when I connect to it using the [Enhanced Session](https://wiki.archlinux.org/title/Hyper-V#Enhanced_session_mode), which uses xrdp, the desktop displays fine, but no applications launch.

**To Reproduce**
Steps to reproduce the behavior:
1. Connect to NixOS 21.05 VM running GNOME via xrdp
2. Try to open gnome-terminal from the applications menu
3. It looks like it is starting (has an icon in the top bar), but then it doesn't.

**Expected behavior**

Gnome terminal opens. (This used to work on NixOS 20.09.)

**Screenshots**
![image](https://user-images.githubusercontent.com/4804/121265748-2523e800-c86e-11eb-9668-50240b29f728.png)

**Additional context**

`systemctl --user` output:
```
● gnome-terminal-server.service                                                                                                                             loaded failed failed    GNOME Terminal Server
● xdg-desktop-portal-gtk.service                                                                                                                            loaded failed failed    Portal service (GTK+/GNOME implementation)
● xdg-desktop-portal.service                                                                                                                                loaded failed failed    Portal service
```
relevant nixos config:
```nix
{
    services.xserver = {
      enable = true;
      desktopManager = {
        gnome3.enable = true;
        xterm.enable = false;
      };
    };

    services.xrdp = {
      enable = true;
      defaultWindowManager = "${pkgs.gnome3.gnome-shell}/bin/gnome-shell";
      package = pkgs.xrdp.overrideAttrs (oldAttrs: {
        configureFlags = oldAttrs.configureFlags ++ [ "--enable-vsock" ];
        postInstall = oldAttrs.postInstall + ''
          substituteInPlace $out/etc/xrdp/xrdp.ini \
            --replace "use_vsock=false" "use_vsock=true" \
            --replace "security_layer=negotiate" "security_layer=rdp" \
            --replace "crypt_level=high" "crypt_level=none" \
            --replace "bitmap_compression=true" "bitmap_compression=false"

          substituteInPlace $out/etc/xrdp/sesman.ini \
            --replace "X11DisplayOffset=10" "X11DisplayOffset=0" \
            --replace "FuseMountName=thinclient_drives" "FuseMountName=host_drives"
        '';
      });
    };

    environment.etc."X11/Xwrapper.config".text = ''
      allowed_users=anybody
    '';
}
```
journal logs:
```
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Activating service name='org.gnome.ControlCenter.SearchProvider' requested by ':1.1' (uid=25001 pid=1539 comm="/nix/store/sv5cbszgsp1j14786c63wzpvjsn9jlbw-gnome-" label="kernel")
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Activating service name='org.gnome.Nautilus' requested by ':1.1' (uid=25001 pid=1539 comm="/nix/store/sv5cbszgsp1j14786c63wzpvjsn9jlbw-gnome-" label="kernel")
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Activating service name='org.gnome.Calculator.SearchProvider' requested by ':1.1' (uid=25001 pid=1539 comm="/nix/store/sv5cbszgsp1j14786c63wzpvjsn9jlbw-gnome-" label="kernel")
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Activating service name='org.gnome.Calendar' requested by ':1.1' (uid=25001 pid=1539 comm="/nix/store/sv5cbszgsp1j14786c63wzpvjsn9jlbw-gnome-" label="kernel")
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Activating service name='org.gnome.Characters.BackgroundService' requested by ':1.1' (uid=25001 pid=1539 comm="/nix/store/sv5cbszgsp1j14786c63wzpvjsn9jlbw-gnome-" label="kernel")
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Activating service name='org.gnome.clocks' requested by ':1.1' (uid=25001 pid=1539 comm="/nix/store/sv5cbszgsp1j14786c63wzpvjsn9jlbw-gnome-" label="kernel")
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Activating service name='org.gnome.seahorse.Application' requested by ':1.1' (uid=25001 pid=1539 comm="/nix/store/sv5cbszgsp1j14786c63wzpvjsn9jlbw-gnome-" label="kernel")
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Activating service name='org.gnome.Photos' requested by ':1.1' (uid=25001 pid=1539 comm="/nix/store/sv5cbszgsp1j14786c63wzpvjsn9jlbw-gnome-" label="kernel")
Jun 08 13:08:39 nix-ryantm org.gnome.Calculator.SearchProvider[38554]: Unable to init server: Could not connect: Connection refused
Jun 08 13:08:39 nix-ryantm .gnome-calculat[38554]: cannot open display: 
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Activated service 'org.gnome.Calculator.SearchProvider' failed: Process org.gnome.Calculator.SearchProvider exited with status 1
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Successfully activated service 'org.gnome.ControlCenter.SearchProvider'
Jun 08 13:08:39 nix-ryantm org.gnome.ControlCenter.SearchProvider[38550]: Unable to init server: Could not connect: Connection refused
Jun 08 13:08:39 nix-ryantm .gnome-control-[38550]: cannot open display: 
Jun 08 13:08:39 nix-ryantm .gnome-shell-wr[1539]: Received error from D-Bus search provider org.gnome.Calculator.desktop: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.gnome.Calculator.SearchProvider exited with status 1
Jun 08 13:08:39 nix-ryantm .gnome-shell-wr[1539]: Received error from D-Bus search provider gnome-control-center.desktop: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Successfully activated service 'org.gnome.clocks'
Jun 08 13:08:39 nix-ryantm org.gnome.clocks[38560]: Unable to init server: Could not connect: Connection refused
Jun 08 13:08:39 nix-ryantm .gnome-clocks-w[38560]: cannot open display: 
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Successfully activated service 'org.gnome.seahorse.Application'
Jun 08 13:08:39 nix-ryantm .gnome-shell-wr[1539]: Received error from D-Bus search provider org.gnome.clocks.desktop: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Jun 08 13:08:39 nix-ryantm org.gnome.seahorse.Application[38562]: Unable to init server: Could not connect: Connection refused
Jun 08 13:08:39 nix-ryantm .seahorse-wrapp[38562]: cannot open display: 
Jun 08 13:08:39 nix-ryantm .gnome-shell-wr[1539]: Received error from D-Bus search provider org.gnome.seahorse.Application.desktop: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Successfully activated service 'org.gnome.Nautilus'
Jun 08 13:08:39 nix-ryantm org.gnome.Nautilus[38552]: Unable to init server: Could not connect: Connection refused
Jun 08 13:08:39 nix-ryantm .nautilus-wrapp[38552]: cannot open display: 
Jun 08 13:08:39 nix-ryantm .gnome-shell-wr[1539]: Received error from D-Bus search provider org.gnome.Nautilus.desktop: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Successfully activated service 'org.gnome.Photos'
Jun 08 13:08:39 nix-ryantm org.gnome.Photos[38564]: Unable to init server: Could not connect: Connection refused
Jun 08 13:08:39 nix-ryantm .gnome-photos-w[38564]: cannot open display: 
Jun 08 13:08:39 nix-ryantm .gnome-shell-wr[1539]: Received error from D-Bus search provider org.gnome.Photos.desktop: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Successfully activated service 'org.gnome.Characters.BackgroundService'
Jun 08 13:08:39 nix-ryantm org.gnome.Characters.BackgroundService[38558]: Unable to init server: Could not connect: Connection refused
Jun 08 13:08:39 nix-ryantm .org.gnome.Char[38558]: cannot open display: 
Jun 08 13:08:39 nix-ryantm .gnome-shell-wr[1539]: Received error from D-Bus search provider org.gnome.Characters.desktop: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Jun 08 13:08:39 nix-ryantm dbus-daemon[1546]: [session uid=25001 pid=1546] Successfully activated service 'org.gnome.Calendar'
Jun 08 13:08:39 nix-ryantm org.gnome.Calendar[38556]: Unable to init server: Could not connect: Connection refused
Jun 08 13:08:39 nix-ryantm .gnome-calendar[38556]: cannot open display: 
Jun 08 13:08:39 nix-ryantm .gnome-shell-wr[1539]: Received error from D-Bus search provider org.gnome.Calendar.desktop: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Jun 08 13:09:03 nix-ryantm dbus-daemon[786]: [system] Failed to activate service 'org.bluez': timed out (service_start_timeout=25000ms)
Jun 08 13:09:06 nix-ryantm org.gnome.Terminal.desktop[38597]: # Error constructing proxy for org.gnome.Terminal:/org/gnome/Terminal/Factory0: Error calling StartServiceByName for org.gnome.Terminal: Timeout was reached
```
**Notify maintainers**

@NixOS/gnome

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.4, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(ryantm): `""`
 - nixpkgs: `/home/ryantm/p/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126265
