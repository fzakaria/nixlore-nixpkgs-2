From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `nixosOptionsDoc`: add `markdownByDefault`, error handling
Date: Fri, 11 Nov 2022 05:36:12 +0000
Message-ID: <200646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200646
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

`markdownByDefault = true` removes the need for `lib.mdDoc` in descriptions. The default behavior is unchanged.

The other commit adds the option name to any errors that may occur.

example error showing option name
```
Traceback (most recent call last):
  File "/nix/store/0jwmryx2kqxavi7jx333vmajjxvpw4a2-mergeJSON.py", line 209, in convertMD
    option['description'] = convertString(name, option['description'])
[...]
  File "/nix/store/0jwmryx2kqxavi7jx333vmajjxvpw4a2-mergeJSON.py", line 61, in not_supported
    raise NotImplementedError("md node not supported yet", name, args, **kwargs)
NotImplementedError: ('md node not supported yet', 'inline_html', ('<literal>',))

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0jwmryx2kqxavi7jx333vmajjxvpw4a2-mergeJSON.py", line 333, in <module>
    json.dump(convertMD(unpivot(options)), fp=sys.stdout)
  File "/nix/store/0jwmryx2kqxavi7jx333vmajjxvpw4a2-mergeJSON.py", line 220, in convertMD
    raise Exception(f"Failed to render option {name}: {str(e)}")
Exception: Failed to render option foo: ('md node not supported yet', 'inline_html', ('<literal>',))
```
This already powers [flake.parts](https://flake.parts) :heavy_check_mark:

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/200646
base-commit: d86977fda8198644dabb84658d36d5d99cfe2af2
