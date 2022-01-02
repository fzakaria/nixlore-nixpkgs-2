From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fprintd 1.92.0 fails to build on latest unstable
Date: Sun, 02 Jan 2022 19:01:44 +0000
Message-ID: <153240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153240
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Package fprintd doesn't build with the latest unstable (currently on commit https://github.com/NixOS/nixpkgs/commit/5b091d4fbe3b7b7493c3b46fe0842e4b30ea24b3).

### Steps To Reproduce

With the following configuration, using ThinkPad X1 Carbon 7th gen:

```nix
security = {
  pam = {
    services = {
      login.fprintAuth = true;
      swaylock-effects.fprintAuth = true;
      sudo.fprintAuth = true;
      system-local-login.fprintAuth = true;
      su.fprintAuth = true;
    };
  };
};

services.fprintd.enable = true;
```

After a `nix flake update` to the latest unstable, the compilation gives an error ([full log](https://gist.github.com/pimeys/1b6073cdccf370b35c621a2ba8f538d3)):

```
error: builder for '/nix/store/8gz3dz8h1yais5vk129xm0wnpln6n0wy-fprintd-1.92.0.drv' failed with exit code 1;
       last 10 log lines:
       > Expected Fail:      0
       > Fail:               0
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            11
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       > FAILED: meson-test
       > /nix/store/cm0di021fzm7kay4q262p23j8bnp5f8z-meson-0.57.1/bin/meson test --no-rebuild --print-errorlogs
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/8gz3dz8h1yais5vk129xm0wnpln6n0wy-fprintd-1.92.0.drv'.
error: 1 dependencies of derivation '/nix/store/pg6gk20xxh6hm5pa1a64i46gaq43iq6x-chfn.pam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9xxjcr38fiywsmp6ak1b4m6ilcqfdq8y-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j07ga9k17agqvlw0gvy9yr7zx80jan2r-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/34yadjxgqpwglaxhqmnnf9rjcbh9n6g6-nixos-system-purrpurr-22.05.20211230.5b091d4.drv' failed to build
```

### Notify maintainers

@abbradar @grahamc

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-21.11pre294109.fbfb79400a0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153240
