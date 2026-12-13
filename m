From: "lepinx" <lepinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: disable ACPI_TINY_POWER_BUTTON
Date: Sun, 13 Dec 2026 23:21:30 +0000
Message-ID: <602114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602114
X-GitHub-Login: lepinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213232130.CsKAj_Yuat717Zb-wn9twj5yz0U4tG1WkJ_0bEKz6f0@z>

The tiny power button driver is an alternative to `ACPI_BUTTON` — `drivers/acpi/Kconfig` declares `depends on !ACPI_BUTTON` — but Kconfig's three-valued logic still allows both to be built as modules, and the generated config for NixOS kernels does exactly that:

```
CONFIG_ACPI_BUTTON=m
CONFIG_ACPI_TINY_POWER_BUTTON=m
```

Both modules then match the same ACPI fixed-event power button on the platform bus, and the winner is decided by module load order. When the tiny driver wins, it reports the firmware's power-button event to PID 1 with `SIGRTMIN+4`, which includes events seen on s2idle resume, so the machine powers off mid-resume (#577729).

NixOS handles the power key through `ACPI_BUTTON` and logind, so the tiny variant is dead weight here. Opting out makes the module set deterministic and lets affected users drop local workarounds.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin

This is a kernel config change, so verification is the generated `.config` rather than a binary:

```
before: CONFIG_ACPI_BUTTON=m  CONFIG_ACPI_TINY_POWER_BUTTON=m
after:  CONFIG_ACPI_BUTTON=m  # CONFIG_ACPI_TINY_POWER_BUTTON is not set
```

A full kernel rebuild is needed to confirm it, which CI does; I did not build the patched kernel locally.

AI assistance is disclosed through the `Assisted-by` trailer in the commit. A human reviewed the change before submission; the reviewer is @lepinx.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602114
base-commit: b016ba7008a8b440f1bb0c0bc074adb1405b571a
