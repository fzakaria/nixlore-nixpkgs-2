From: "stefanDeveloper" <stefanDeveloper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gdm: Child process -1447 was already dead
Date: Fri, 15 Oct 2021 08:48:34 +0000
Message-ID: <141731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141731
X-GitHub-Login: stefanDeveloper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After rebuilding my configuration my `display-manager` gives me the following the issue (`journalctl -b -u display-manager`):
```log
-- Journal begins at Mon 2021-10-11 13:07:25 CEST, ends at Fri 2021-10-15 10:37:37 CEST. --
Oct 15 10:34:27 nixos-stefan systemd[1]: Starting X11 Server...
Oct 15 10:34:27 nixos-stefan systemd[1]: Started X11 Server.
Oct 15 10:34:38 nixos-stefan gdm-password][1818]: gkr-pam: unable to locate daemon control file
Oct 15 10:34:38 nixos-stefan gdm-password][1818]: gkr-pam: stashed password to try later in open session
Oct 15 10:34:38 nixos-stefan gdm-password][1818]: pam_unix(gdm-password:session): session opened for user XXXX(uid=1000) by (uid=0)
Oct 15 10:34:38 nixos-stefan gdm-password][1818]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Oct 15 10:34:41 nixos-stefan gdm[1388]: Gdm: Child process -1447 was already dead.
```

After I restart my computer the `display-manager` does not want to start anymore. I have to do a hard-reboot in order to get it back.

Here's my gnome configuration:
```nix
{pkgs, ...}:
{
    services = {
      # Enable the X11 windowing system.
      xserver = {
        enable = true;
        # Enable the GNOME Desktop Environment.
        displayManager.gdm.enable = true;
        desktopManager.gnome.enable = true;
        # Configure keymap in X11
        layout = "us,de";
        # xkbOptions = "altwin:alt_win";
      };
  
      # Enable CUPS to print documents.
      # Currently not working
      printing.enable = true;
      printing.drivers = with pkgs; [ canon-cups-ufr2 ];
    };
    programs.dconf.enable = true;
    services.dbus.packages = [ pkgs.gnome3.dconf ];
    services.udev.packages = [ pkgs.gnome3.gnome-settings-daemon ];
    services.gnome.games.enable = false;
    environment.systemPackages = with pkgs; [
      # GNOME
      gnome.gnome-tweaks
      # extensions
      gnomeExtensions.appindicator
      gnomeExtensions.dash-to-panel
      
      gnome3.adwaita-icon-theme
    ];
    environment.gnome.excludePackages = with pkgs; [ 
      # gnome.cheese 
      # gnome.gnome-terminal 
      gnome-photos 
      gnome.gedit 
      epiphany
      evince
      gnome.gnome-characters
      gnome.totem
      gnome-tour

      gnome.gnome-music
      gnome.yelp
      gnome.gnome-maps
      gnome.geary
    ];
}
```

Is there something I miss here? I assume the logs of the `display-manager` is not supposed to be.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05pre295245.9a40f18db37 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(stefan): `""`
 - channels(root): `"nixos-21.05.3787.564cb4d81d4, home-manager-21.05, nixos-hardware, nixpkgs-21.05pre295245.9a40f18db37, nixpkgs-unstable-21.11pre320922.ee084c02040"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141731
