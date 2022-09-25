From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tarlz: 0.22 -> 0.23
Date: Sun, 25 Sep 2022 23:57:19 +0000
Message-ID: <192973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192973
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Changes in version 0.23:

   * Tarlz now can create and decode the extended records 'atime' and
'mtime', allowing times beyond the ustar range (before 1970-01-01 00:00:00
UTC or after 2242-03-16 12:56:31 UTC).

   * Tarlz now can create and decode the extended records 'uid' and 'gid',
allowing user and group IDs beyond the ustar limit of 2_097_151.

   * The new option '--ignore-overflow', which makes '-d, --diff' ignore
differences in mtime caused by overflow on 32-bit systems, has been added.

   * Tarlz now refuses to read archive data from a terminal or write archive
data to a terminal. (Reported by DustDFG).

   * In the date format of option '--mtime' the time of day 'HH:MM:SS' is
now optional and defaults to '00:00:00'. Both space and 'T' are now accepted
as separator between date and time.

   * Diagnostics caused by invalid arguments to command line options now
show the argument and the name of the option.

   * Tarlz now diagnoses separately the failure to create an intermediate
directory during extraction.

   * Failure to extract a member due to environmental problems is no longer
fatal in serial extraction. (It was already non-fatal in parallel extraction).

   * The diagnostics emitted by the parallel decoder should now be identical
to the corresponding diagnostics of the serial decoder.

   * Column alignment has been improved in listings by printing "user/group
size" in a field of minimum width 19 with at least 8 characters for size.

   * The diagnostic shown when the filesystem reports a wrong st_size for a
symbolic link has been improved. (Reported by Jason Lenz).

   * The diagnostic "File is the archive" has been changed to "Archive can't
contain itself" following a similar change made by Paul Eggert to GNU tar.

   * The warning "Removing leading '/' from member names." is now not shown
when compressing nor if the member causing it is excluded with '--exclude'.

   * The texinfo category of the manual has been changed from 'Data
Compression' to 'Archiving' to match that of GNU tar.

   * 'end-of-archive' (EOA) is now used consistently to refer to the blocks
of binary zeros used to mark the end of the archive.

   * Operations are now listed before options in the --help output and in
the manual.

   * Many small improvements have been made to the code and documentation.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192973
base-commit: e768d0d155d5835809bebe37d95e286e515f074a
