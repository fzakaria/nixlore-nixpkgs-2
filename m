From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUPS cannot print to network printer due to mdns timeouts
Date: Mon, 05 Apr 2021 21:08:52 +0000
Message-ID: <118628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118628
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When printing to Brother MFC-L2700DW printer (with [this package](https://github.com/wentasah/nix-conf/blob/main/pkgs/mfcl2700dwcupswrapper.nix) created from a similar model in nixpkgs), CUPS often (but not always) complains about "_Impossible to connect to printerCCB4208.local: Name or service not known_" even though I followed the [instructions from NixOS wiki](https://nixos.wiki/wiki/Printing#Client_.28Linux.29) and enabled `services.avahi.nssmdns`.

**To Reproduce**
Steps to reproduce the behavior:
1. Get Brother MFC-L2700DW printer.
2. Configure NixOS as follows:
   ```nix
   {
     services.printing.enable = true;
     services.printing.drivers = with pkgs; [
       mfcl2700dwlpr
       mfcl2700dwcupswrapper
     ];
     services.avahi.enable = true;
     # Important to resolve .local domains of printers, otherwise you get an error
     # like  "Impossible to connect to XXX.local: Name or service not known"
     services.avahi.nssmdns = true;
   }
   ```
   (full configuration [available here](https://github.com/wentasah/nix-conf/blob/bc87611c9bab9bdeb46a99d13cb16e12f3cec123/steelpick/configuration.nix#L218-L230))
3. Print something
4. Browse to http://localhost:631/printers/Brother_MFC-L2700DW_series and see the "_Impossible to connect to printerCCB4208.local: Name or service not known_" message.

**Expected behavior**
The job is sent to the printer and printed.

**Additional context**
When the printer cannot be connected, running `systemctl restart cups nscd` usually helps and the stuck job gets to the printer.

After my investigation, I think that the cause is long delay in mDNS name resolution. By default NixOS uses `mdns` NSS module, which tries to resolve both IPv4 and IPv6 addresses sequentially. It seems to start with IPv6, which does not resolve to a valid address so after 5s timeout the resolution continues with IPv4. So the address of the printer is returned after slightly more that 5 seconds (can be verified with `time getent hosts printerCCB4208.local`), which seems to be too long for CUPS so it gives up and tries again later and the same repeats, because nscd in NixOS does not cache the results.

My current solution to the problem is to switch from `mdns` NSS to `mdns4` with the following in my `configuration.nix`:
```nix
{
  services.avahi.nssmdns = false; # Use my settings from below
  # settings from avahi-daemon.nix where mdns is replaced with mdns4
  system.nssModules = with pkgs.lib; optional (!config.services.avahi.nssmdns) pkgs.nssmdns;
  system.nssDatabases.hosts = with pkgs.lib; optionals (!config.services.avahi.nssmdns) (mkMerge [
    (mkOrder 900 [ "mdns4_minimal [NOTFOUND=return]" ]) # must be before resolve
    (mkOrder 1501 [ "mdns4" ]) # 1501 to ensure it's after dns
  ]);
}
```
I've also tried `services.avahi.ipv6 = false;` but it didn't help.

The question is whether to make it easier for others. Possible things that come to my mind:
- Document this at Wiki
- Extend [avahi-daemon.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/avahi-daemon.nix#L203) to provide e.g. `nssmdns4` option.
- Enable caching in nscd
- Something else?

**Notify maintainers**

@matthewbauer @andir

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 21.05pre279456.04a2b269d89 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre279456.04a2b269d89, nixos-hardware"`
 - channels(wsh): `"home-manager"`
 - nixpkgs: `/home/wsh/nix/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- cups
# a list of nixos modules affected by the problem
module:
- avahi-daemon
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118628
