From: "maydayv7" <maydayv7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Printer is not recognized when SANE is enabled
Date: Wed, 24 Nov 2021 03:46:21 +0000
Message-ID: <147217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147217
X-GitHub-Login: maydayv7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `hardware.sane` is enabled, my printer is not recognized by `cups`. Initially, when the option was not enabled, my printer would immediately get recognized upon plugging in the USB, show up in the Printers section in `gnome-control-center`, and printing also works fine. After enabling SANE, the printer is not recognized, but the in-built scanner gets recognized and works properly in apps like `simple-scan`. After disabling it and running `nixos-rebuild switch`, the printer is again immediately recognized, but obviously the scanner doesn't work.

### Steps To Reproduce
Configuration:
```
hardware.sane.enable = true;
services.printing =
{
  enable = true;
  drivers = with pkgs; [ gutenprint cnijfilter2 ];
};
```

### Expected behavior
Both the printer and scanner must function and get recognized properly when the above-mentioned configuration is applied.

### Logs
*SANE did not give any errors*
`journalctl -xb | grep cups`
Error after enabling `hardware.sane`:
```
Nov 23 21:40:31 Vortex cupsd[1315]: [Client 17] Started "/nix/store/qdnc2arp8pqjv1y9989lr9rr657iclsf-cups-progs/lib/cups/daemon/cups-deviced" (pid=3347, file=16)
Nov 23 21:40:31 Vortex cupsd[1315]: [CGI] cups-brf must be called as root
Nov 23 21:40:31 Vortex cupsd[1315]: [cups-deviced] PID 3349 (cups-brf) stopped with status 1!
Nov 23 21:40:32 Vortex cupsd[1315]: Expiring subscriptions...
Nov 23 21:40:33 Vortex cupsd[1315]: [cups-driverd] Read "/var/cache/cups/ppds.dat", 148 PPDs...
Nov 23 21:40:33 Vortex cupsd[1315]: [cups-driverd] No new or changed PPDs...
```

After disabling it, the printer gets recognized:
```
Nov 23 22:05:21 Vortex cupsd[1315]: REQUEST localhost - - "POST / HTTP/1.1" 200 175 CUPS-Get-Devices -
Nov 23 22:05:22 Vortex cupsd[1315]: Expiring subscriptions...
Nov 23 22:05:22 Vortex cupsd[1315]: REQUEST localhost - - "POST / HTTP/1.1" 200 1027377 CUPS-Get-PPDs -
Nov 23 22:05:22 Vortex cupsd[1315]: REQUEST localhost - - "POST /admin/ HTTP/1.1" 401 345 CUPS-Add-Modify-Printer successful-ok
Nov 23 22:05:22 Vortex cupsd[1315]: Setting MG2500-series device-uri to "usb://Canon/MG2500%20series?serial=16A80E&interface=1" (was "file:///dev/null".)
Nov 23 22:05:22 Vortex cupsd[1315]: Registering ICC color profiles for "MG2500-series".
Nov 23 22:05:22 Vortex cupsd[1315]: New printer "MG2500-series" added by "root".
Nov 23 22:05:22 Vortex cupsd[1315]: REQUEST localhost - root "POST /admin/ HTTP/1.1" 200 345 CUPS-Add-Modify-Printer successful-ok
Nov 23 22:05:22 Vortex cupsd[1315]: Printer "MG2500-series" started by "root".
Nov 23 22:05:22 Vortex cupsd[1315]: REQUEST localhost - root "POST /admin/ HTTP/1.1" 200 129 Resume-Printer successful-ok
Nov 23 22:05:22 Vortex cupsd[1315]: Printer "MG2500-series" now accepting jobs ("root").
Nov 23 22:05:22 Vortex cupsd[1315]: REQUEST localhost - root "POST /admin/ HTTP/1.1" 200 129 CUPS-Accept-Jobs successful-ok
Nov 23 22:05:22 Vortex cupsd[1315]: Default destination set to "MG2500-series" by "root".
Nov 23 22:05:22 Vortex cupsd[1315]: REQUEST localhost - root "POST /admin/ HTTP/1.1" 200 129 CUPS-Set-Default successful-ok
Nov 23 22:05:23 Vortex cupsd[1315]: Expiring subscriptions...
Nov 23 22:05:24 Vortex cupsd[1315]: Expiring subscriptions...
Nov 23 22:05:24 Vortex cupsd[1315]: REQUEST localhost - - "POST / HTTP/1.1" 200 150 Cancel-Subscription successful-ok
Nov 23 22:05:24 Vortex cupsd[1315]: REQUEST localhost - - "POST / HTTP/1.1" 200 150 Cancel-Subscription client-error-not-found
Nov 23 22:05:25 Vortex cupsd[1315]: Expiring subscriptions...
Nov 23 22:05:49 Vortex cupsd[1315]: Saving printers.conf...
Nov 23 22:05:49 Vortex cupsd[1315]: Saving classes.conf...
Nov 23 22:05:49 Vortex cupsd[1315]: Generating printcap /etc/printcap...
Nov 23 22:05:49 Vortex cupsd[1315]: Saving subscriptions.conf...
Nov 23 22:05:49 Vortex cupsd[1315]: Expiring subscriptions...
Nov 23 22:05:50 Vortex cupsd[1315]: Expiring subscriptions...
```

### Notify maintainers
*Based on commit history for the SANE and `cupsd` modules*
@symphorien @supersandro2000 @cab404 @Profpatsch @matthewbauer

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.16-lqx1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `""`
 - channels(v7): `""`
 - nixpkgs: `/nix/store/2qirxpxpba09i0ndh55avywirphdgkg3-source`
```
**Printer:** CANON Pixma MG 2570
**Driver:** CUPS+Gutenprint v5.3.4

### Maintainer information
```yaml
# A list of NixOS Modules affected by the problem
module:
services/hardware/sane.nix 
services/printing/cupsd.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147217
