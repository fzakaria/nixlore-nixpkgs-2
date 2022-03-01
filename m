From: "fullykubed" <fullykubed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SANE hangs when using brscan5 backend with certain scanners
Date: Tue, 01 Mar 2022 04:16:22 +0000
Message-ID: <162304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162304
X-GitHub-Login: fullykubed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

SANE hangs when reading the results of a scan using brscan5 backend and the ADS-2800 scanner.

Observations:

- Can find and connect to the scanner
- Is able to detect when the document feeder is empty or full
- Is able to initiate a scan
- Appears to hang when reading the scanned bytes from the document
- Same behavior observed regardless of connecting via WLAN, LAN, or USB.
- Same behavior observed when using version 1.2.9 and 1.2.7 (1.2.6 from `nixos-21.11` is no longer provided on Brother's website)
- Same behavior observed after disabling firewalls and ipv6
- Same behavior observed after enabling + disabling `avahi` with `nssmdns` and `reflector` enabled + disabled as well
- I have another scanner in my Brother printer (HL-L2395DW) which works fine under these configurations; though it connects using the  sane-escl backend (`escl:http://fe80::dee9:94ff:fe1b:9728:80`)

### Steps To Reproduce

1. Connect an ADS-2XXX scanner from Brother to your local network or computer via USB
2. Set up the following configuration:
```nix
  # Scanning driver for Brother scanners (brother no longer provides the default version in nixpkgs)
  nixpkgs.overlays = [
    (self: super: {
      brscan5 = config.nix-unstable.brscan5; # Alias for nixos-unstable since broken on nixos-21.11
    })
  ];
  hardware.sane = {
    enable = true;
    brscan5.enable = true;
  };
  services.saned.enable = true;
```
3. Attempt to scan using any scanner (e.g., simplescan, `gscan2pdf`, `scanimage`, etc.)
4. Program will hang after the scanner scans the documents (yes, the scanner does actually scan the documents; SANE just cannot read the results using this backend)

### Expected behavior

SANE is able to read the scanned bytes back rather than hang.

### Logs

Here is an `stace` of the a `scanimage` run when connected via USB. Notice that it appears to hang when trying to first read the results of the scanned image: https://pastebin.com/M3iU0LLU

Results of `netstat -tuonp` for the saned ports:
```text
tcp        9      0 127.0.0.1:6566          127.0.0.1:36186         CLOSE_WAIT  1/systemd            off (0.00/0/0)
tcp        9      0 127.0.0.1:6566          127.0.0.1:36174         CLOSE_WAIT  1/systemd            off (0.00/0/0)
tcp        0      0 127.0.0.1:36252         127.0.0.1:6566          ESTABLISHED 331273/scanimage     off (0.00/0/0)
tcp        0      0 127.0.0.1:6566          127.0.0.1:36244         ESTABLISHED 1/systemd            off (0.00/0/0)
tcp        0      0 127.0.0.1:36244         127.0.0.1:6566          ESTABLISHED 327271/simple-scan   off (0.00/0/0)
tcp        9      0 127.0.0.1:6566          127.0.0.1:36148         CLOSE_WAIT  1/systemd            off (0.00/0/0)
tcp        0      0 127.0.0.1:6566          127.0.0.1:36252         ESTABLISHED 1/systemd            off (0.00/0/0)
```
Results of `scanimage -L`:
```text
device `v4l:/dev/video1' is a Noname HD Webcam C615 virtual device
device `net:localhost:brother5:bus3;dev3' is a Brother ADS-2800W USB scanner
```
Results of  `brsaneconfig5 -d`
```text
sane-find-scanner

  # sane-find-scanner will now attempt to detect your scanner. If the
  # result is different from what you expected, first make sure your
  # scanner is powered up and properly connected to your computer.

  # No SCSI scanners found. If you expected something different, make sure that
  # you have loaded a kernel SCSI driver for your SCSI adapter.
  # Also you need support for SCSI Generic (sg) in your operating system.
  # If using Linux, try "modprobe sg".

could not open USB device 0x1d6b/0x0003 at 008:001: Access denied (insufficient permissions)
could not open USB device 0x04d9/0x4545 at 007:010: Access denied (insufficient permissions)
could not open USB device 0x046d/0xc52b at 007:009: Access denied (insufficient permissions)
could not open USB device 0x0a5c/0x21e8 at 007:008: Access denied (insufficient permissions)
could not open USB device 0x0bda/0x5411 at 007:007: Access denied (insufficient permissions)
could not open USB device 0x0556/0x0001 at 007:006: Access denied (insufficient permissions)
could not open USB device 0x046d/0x082c at 007:005: Access denied (insufficient permissions)
could not open USB device 0x0bda/0x5411 at 007:003: Access denied (insufficient permissions)
could not open USB device 0x0e8d/0x7612 at 007:002: Access denied (insufficient permissions)
could not open USB device 0x1d6b/0x0002 at 007:001: Access denied (insufficient permissions)
could not open USB device 0x1d6b/0x0003 at 006:001: Access denied (insufficient permissions)
could not open USB device 0x1d6b/0x0002 at 005:001: Access denied (insufficient permissions)
could not open USB device 0x174c/0x3074 at 004:002: Access denied (insufficient permissions)
could not open USB device 0x1d6b/0x0003 at 004:001: Access denied (insufficient permissions)
found USB scanner (vendor=0x04f9 [Brother], product=0x03b9 [ADS-2800W]) at libusb:003:007
could not open USB device 0x174c/0x2074 at 003:002: Access denied (insufficient permissions)
could not open USB device 0x1d6b/0x0002 at 003:001: Access denied (insufficient permissions)
could not open USB device 0x1d6b/0x0003 at 002:001: Access denied (insufficient permissions)
could not open USB device 0x8087/0x0029 at 001:004: Access denied (insufficient permissions)
could not open USB device 0x0b05/0x18f3 at 001:005: Access denied (insufficient permissions)
could not open USB device 0x05e3/0x0610 at 001:003: Access denied (insufficient permissions)
could not open USB device 0x1d6b/0x0002 at 001:001: Access denied (insufficient permissions)
  # Your USB scanner was (probably) detected. It may or may not be supported by
  # SANE. Try scanimage -L and read the backend's manpage.

  # Not checking for parallel port scanners.

  # Most Scanners connected to the parallel port or other proprietary ports
  # can't be detected by this program.

  # You may want to run this program as root to find all devices. Once you
  # found the scanner devices, be sure to adjust access permissions as
  # necessary.
-----------------------------
ls -R -all /proc/bus/usb
ls: cannot access '/proc/bus/usb': No such file or directory
-----------------------------
cat /proc/bus/usb/devices
cat: /proc/bus/usb/devices: No such file or directory
-----------------------------
scanimage -L
device `v4l:/dev/video1' is a Noname HD Webcam C615 virtual device
device `net:localhost:brother5:bus3;dev3' is a Brother ADS-2800W USB scanner
-----------------------------
-----------------------------
ping
```
### Notify maintainers

@mattchrist

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.25, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336177.1622abf0e78"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162304
