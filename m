From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon greeter crashes since NixOS 21.11 upgrade
Date: Tue, 21 Dec 2021 18:11:42 +0000
Message-ID: <151609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151609
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since upgrading to NixOS 21.11, the pantheon greeter crashes on me most of the time. It takes multiple restart attempts for me to get a working graphical session. Due to some additional problems with my graphics cards setup I haven't been able to debug this until today. The relevant upstream issue seems to be https://github.com/elementary/greeter/issues/578, this is half "this is an issue I ran into, should we do something on our end?", half "here's a workaround until this is fixed upstream":

The issue is the Pantheon greeter crashing in a loop, eventually giving up & failing the whole graphical session. `/var/log/lightdm/seat0-greeter.log` has the following to say:
> ```
> (io.elementary.greeter:7389): Handy-WARNING **: 17:56:55.751: Failed to load icon: Fehler beim Öffnen der Datei »/home/bt1cn/.face«: Permission denied
> 
> ** (io.elementary.greeter:7389): CRITICAL **: 17:56:55.755: MainWindow.vala:358: prompt: `Password: ' (1)
> ```

Relevant part of my system config is [here](https://github.com/OPNA2608/nixos-config/blob/e46b379167080cf43527469e8d869714ee06f8b0/profiles/desktop.nix#L19-L28). (not pushed 21.11 changes yet but none of those options were touched)

Switching to the GTK greeter helped me reliably get into a graphical session again. Stopping `display-manager.service` and switching back and forth between the `gtk` and `pantheon` ones has confirmed this for me:

```nix
{
  services.xserver = {
    greeters.gtk.enable = lib.mkForce true;
    greeter = {
      package = lib.mkForce pkgs.lightdm_gtk_greeter.xgreeters;
      name = lib.mkForce "lightdm-gtk-greeter";
    };
  };
}
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be on 21.11
2. `services.xserver.displayManager.lightdm.greeters.pantheon.enable = true`
3. Restart

### Expected behavior
A reliably working graphical session.

### Screenshots
A video of an attemped `display-manager.service` restart:

https://user-images.githubusercontent.com/23431373/146973618-b9f24ff1-4043-403b-a377-24a74abcaeeb.mp4



### Additional context
https://github.com/elementary/greeter/issues/578

### Notify maintainers
@NixOS/pantheon 

### Metadata
```console
bt1cn@NixTop:~
↪ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(bt1cn): `"unstable-22.05pre336298.bc5d68306b4"`
 - channels(root): `"nixos-21.11.334247.573095944e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151609
