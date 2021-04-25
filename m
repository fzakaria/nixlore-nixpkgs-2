From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 00:06:49 +0000
Message-ID: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There should not be the need to run our favorite backup tool as root.
Why don't we execute it as a DynamicUser and give it permissions to
bypass discrectionary access control.
```
       CAP_DAC_READ_SEARCH
              * Bypass file read permission checks and directory read
                and execute permission checks;
              * invoke open_by_handle_at(2);
              * use the linkat(2) AT_EMPTY_PATH flag to create a link to
                a file referred to by a file descriptor.
```
*capabitilies(7)*

This would still be a reduced surface area, than what we have today.

Instead of embedding the pre and post hook into the backup script we
move them to ExecStartPre and ExecStopPost and grant them full
privileges, so they can still achieve tasks like create and delete
snapshots. They are short running scripts and have less surface area
than the whole of borgbackup.

This doesn't come without breaking changes. The `archiveName` could
previously be passed in the `preHook` option, but that will stop working
as soon as we move the hooks into their own scripts. We could alleviate
this problem by setting up an explicit `archiveName` option, that is
being passed into the main backup script.

There is currently also the issue, that the `local` nixos tests job will
not run, because borgbackup cannot write to the local backup location.
This could be fixed by adding the location to `readWritePaths`, but
first we would have to determine if it was actually a local path, and
not a remote one.

Also some users might already have configured borgbackup to have more
constrained user and group settings, so I could imagine this could
extend the permission of those jobs. But I think this could be a
more secure default for most people.

The whole idea apparently isn't new, it came up over at the borg-
backup upstream issue tracker back in 2017.

https://github.com/borgbackup/borg/issues/2125

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120571
base-commit: d665f8499a245d90e41c3f6cd10bff2cbbdab2f5
