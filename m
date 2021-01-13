From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] usbguard: 0.7.8 -> 1.0.0
Date: Wed, 13 Jan 2021 17:00:32 +0000
Message-ID: <109296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109296
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@tnias

Bump usbguard to `1.0.0`, build "fully" from source\*, `nixpkgs-fmt`, add `longDescription`

\* (was previously built from source + pre-bundled with the submodules and some autoconfig)
```
λ ./result/bin/usbguard --help
 Usage: usbguard [OPTIONS] <command> [COMMAND OPTIONS] ...

 Options:

 Commands:
  get-parameter <name>           Get the value of a runtime parameter.
  set-parameter <name> <value>   Set the value of a runtime parameter.
  list-devices                   List all USB devices recognized by the USBGuard daemon.
  allow-device <id|rule|p-rule>  Authorize a device to interact with the system.
  block-device <id|rule|p-rule>  Deauthorize a device.
  reject-device <id|rule|p-rule> Deauthorize and remove a device from the system.

  list-rules                     List the rule set (policy) used by the USBGuard daemon.
  append-rule <rule>             Append a rule to the rule set.
  remove-rule <id>               Remove a rule from the rule set.

  generate-policy                Generate a rule set (policy) based on the connected USB devices.
  watch                          Watch for IPC interface events and print them to stdout.
  read-descriptor                Read a USB descriptor from a file and print it in human-readable form.

  add-user <name>                Add USBGuard IPC user/group (requires root privilges)
  remove-user <name>             Remove USBGuard IPC user/group (requires root privileges)
```
Contents:
```
result
├── bin
│   ├── usbguard
│   ├── usbguard-daemon
│   ├── usbguard-dbus
│   └── usbguard-rule-parser
├── etc
│   └── usbguard
│       ├── IPCAccessControl.d
│       ├── rules.conf
│       └── usbguard-daemon.conf
├── include
│   └── usbguard
│       ├── Audit.hpp
│       ├── ConfigFile.hpp
│       ├── Device.hpp
│       ├── DeviceManagerHooks.hpp
│       ├── DeviceManager.hpp
│       ├── Exception.hpp
│       ├── Interface.hpp
│       ├── IPCClient.hpp
│       ├── IPCServer.hpp
│       ├── KeyValueParser.hpp
│       ├── Logger.hpp
│       ├── MemoryRuleSet.hpp
│       ├── Policy.hpp
│       ├── Predicates.hpp
│       ├── RuleCondition.hpp
│       ├── Rule.hpp
│       ├── RuleSet.hpp
│       ├── Typedefs.hpp
│       ├── USBGuard.hpp
│       └── USB.hpp
├── lib
│   ├── libusbguard.la
│   ├── libusbguard.so -> libusbguard.so.1.0.0
│   ├── libusbguard.so.1 -> libusbguard.so.1.0.0
│   ├── libusbguard.so.1.0.0
│   └── pkgconfig
│       └── libusbguard.pc
├── sbin -> bin
├── share
│   ├── dbus-1
│   │   ├── system.d
│   │   │   └── org.usbguard1.conf
│   │   └── system-services
│   │       └── org.usbguard1.service
│   ├── man
│   │   ├── man1
│   │   │   └── usbguard.1.gz
│   │   ├── man5
│   │   │   ├── usbguard-daemon.conf.5.gz
│   │   │   └── usbguard-rules.conf.5.gz
│   │   └── man8
│   │       ├── usbguard-daemon.8.gz
│   │       └── usbguard-dbus.8.gz
│   └── polkit-1
│       └── actions
│           └── org.usbguard1.policy
└── var
    └── log
        └── usbguard
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS (x86_64)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109296
base-commit: 65aca46e9e300b7f8d4451926449283b82330b41
