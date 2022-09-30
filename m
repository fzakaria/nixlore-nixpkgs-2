From: "usrfriendly" <usrfriendly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vial does not work with keyboard
Date: Fri, 30 Sep 2022 00:44:47 +0000
Message-ID: <193619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193619
X-GitHub-Login: usrfriendly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I get the following output when I launch Vial 0.6.0 with a keyboard (CTSC40) connected via USB:

I've got a mechanical keyboard that can only be configured via the open source application Vial, which *is* packaged in NixOS, at the latest version (0.60 in unstable).

I installed it via my configuration.nix, adding it to the package field like I have any other package.

My next stop was to check upstream, which suggests adding a udev rule that is already present in [default.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/misc/vial/default.nix#L27), but adding it doesn't resolve the issue.

I added the udev rule to configuration.nix with the following:
```
  # set udev rule for Vial
  services.udev.extraRules = ''
    'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666", TAG+="uaccess", TAG+="udev-acl"'
    '';
```
However, with and without this custom rule, identical to the one in the package's default.nix, I get the following output:
```
INFO:root:Matching VID=586A, PID=0040, serial=vial:f64c2b3c, path=b'/dev/hidraw0' - vial serial magic
WARNING:root:is_rawhid: b'/dev/hidraw0' does not match - usage_page=0001 usage=06
INFO:root:Matching VID=586A, PID=0040, serial=vial:f64c2b3c, path=b'/dev/hidraw1' - vial serial magic
WARNING:root:is_rawhid: b'/dev/hidraw1' does not match - open_path error open failed
INFO:root:Matching VID=586A, PID=0040, serial=vial:f64c2b3c, path=b'/dev/hidraw2' - vial serial magic
WARNING:root:is_rawhid: b'/dev/hidraw2' does not match - usage_page=0001 usage=80
INFO:root:Matching VID=586A, PID=0040, serial=vial:f64c2b3c, path=b'/dev/hidraw2' - vial serial magic
WARNING:root:is_rawhid: b'/dev/hidraw2' does not match - usage_page=000C usage=01
INFO:root:Matching VID=586A, PID=0040, serial=vial:f64c2b3c, path=b'/dev/hidraw2' - vial serial magic
WARNING:root:is_rawhid: b'/dev/hidraw2' does not match - usage_page=0001 usage=06
INFO:root:Matching VID=7070, PID=5342, serial=, path=b'/dev/hidraw5' - VIA stack
WARNING:root:is_rawhid: b'/dev/hidraw5' does not match - usage_page=0001 usage=06
INFO:root:Matching VID=7070, PID=5342, serial=, path=b'/dev/hidraw6' - VIA stack
WARNING:root:is_rawhid: b'/dev/hidraw6' does not match - usage_page=0001 usage=80
INFO:root:Matching VID=7070, PID=5342, serial=, path=b'/dev/hidraw6' - VIA stack
WARNING:root:is_rawhid: b'/dev/hidraw6' does not match - usage_page=000C usage=01
INFO:root:Matching VID=7070, PID=5342, serial=, path=b'/dev/hidraw6' - VIA stack
WARNING:root:is_rawhid: b'/dev/hidraw6' does not match - usage_page=0001 usage=06
```
but am unable to change settings on the keyboard.
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Vial via configuration.nix
2. Plug keyboard in
3. start Vial application

### Expected behavior
The keyboard should be recognized by the Vial application, display onscreen, and allow configuration

### Screenshots
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/2502060/193165638-5f64b5b4-b815-4e64-812f-600b5d910b7e.png)
![image](https://user-images.githubusercontent.com/2502060/193165691-09da13a7-1ae2-4361-b1a8-991c362b6900.png)

### Additional context
I confirmed it was not the keyboard by testing in Windows and ArchLinux.  I manually applied the udev rule recommended by upstream's documentation as well:
```
  services.udev.extraRules = ''   
    'KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666", TAG+="uaccess", TAG+="udev-acl"'
    '';
```
The same issue occurs in either state.

### Notify maintainers

@Kranzes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
arin@nixdesk:~/Downloads$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.11 (Raccoon), 22.11pre411457.62228ccc672`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193619
