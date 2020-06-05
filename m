From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pgloader: Use OpenSSL 1.0.2 (incompatible with OpenSSL 1.1)
Date: Fri, 05 Jun 2020 10:57:59 +0000
Message-ID: <89533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89533
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/dimitri/pgloader/issues/1081 and https://github.com/dimitri/pgloader/issues/794

###### Motivation for this change

This commit fixes an issue with logging into a local postgresql installation via user based authentication.  The following error occurs when using OpenSSL 1.1:
```
KABOOM!
FATAL error: Failed to connect to pgsql at "myserver.address" (port 5432) as user "user": The alien function "CRYPTO_num_locks" is undefined.
An unhandled error condition has been signalled:
   Failed to connect to pgsql at "myserver.address" (port 5432) as user "user": The alien function "CRYPTO_num_locks" is undefined.
```
Using OpenSSL 1.0.2 works fine as a workaround.  I do not know of any tracking issue where they are seeking to fix this behavior upstream.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89533
base-commit: abb2f6038ce89fc88e99cbe3e06a2e36dcd2a9c0
