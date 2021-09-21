From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] sabnzbd: 3.4.0 -> 3.4.2, add missing dependencies, add a simple test
Date: Tue, 21 Sep 2021 11:42:30 +0000
Message-ID: <138800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138800
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add [two missing, new dependencies](https://github.com/sabnzbd/sabnzbd/blame/e7527c45cde697ae1a4b3439fab625d1d3ce1f0c/requirements.txt#L11-L12) for sabnzbd with version 3.4.0. Also added a simple test which catches this error and add myself as an additional maintainer.

Also updated to latest version https://github.com/sabnzbd/sabnzbd/releases/tag/3.4.1 and https://github.com/sabnzbd/sabnzbd/releases/tag/3.4.2
```
./result/bin/sabnzbd --help
Traceback (most recent call last):
  File "/nix/store/cgc7rppaz8nkp8sw7bzfsbnpxi5ifxx2-sabnzbd-3.4.0/SABnzbd.py", line 56, in <module>
    import sabnzbd
  File "/nix/store/cgc7rppaz8nkp8sw7bzfsbnpxi5ifxx2-sabnzbd-3.4.0/sabnzbd/__init__.py", line 91, in <module>
    import sabnzbd.rss as rss
  File "/nix/store/cgc7rppaz8nkp8sw7bzfsbnpxi5ifxx2-sabnzbd-3.4.0/sabnzbd/rss.py", line 35, in <module>
    import sabnzbd.emailer as emailer
  File "/nix/store/cgc7rppaz8nkp8sw7bzfsbnpxi5ifxx2-sabnzbd-3.4.0/sabnzbd/emailer.py", line 36, in <module>
    from sabnzbd.notifier import check_cat
  File "/nix/store/cgc7rppaz8nkp8sw7bzfsbnpxi5ifxx2-sabnzbd-3.4.0/sabnzbd/notifier.py", line 36, in <module>
    from sabnzbd.newsunpack import create_env
  File "/nix/store/cgc7rppaz8nkp8sw7bzfsbnpxi5ifxx2-sabnzbd-3.4.0/sabnzbd/newsunpack.py", line 60, in <module>
    from sabnzbd.nzbstuff import NzbObject, NzbFile
  File "/nix/store/cgc7rppaz8nkp8sw7bzfsbnpxi5ifxx2-sabnzbd-3.4.0/sabnzbd/nzbstuff.py", line 89, in <module>
    from sabnzbd.deobfuscate_filenames import is_probably_obfuscated
  File "/nix/store/cgc7rppaz8nkp8sw7bzfsbnpxi5ifxx2-sabnzbd-3.4.0/sabnzbd/deobfuscate_filenames.py", line 38, in <module>
    import sabnzbd.utils.file_extension as file_extension
  File "/nix/store/cgc7rppaz8nkp8sw7bzfsbnpxi5ifxx2-sabnzbd-3.4.0/sabnzbd/utils/file_extension.py", line 8, in <module>
    import puremagic
ModuleNotFoundError: No module named 'puremagic'

./result/bin/sabnzbd --help
Traceback (most recent call last):
  File "/nix/store/awxj5kr0cgg72fxqdcapaa18yvfj8nzy-sabnzbd-3.4.0/SABnzbd.py", line 56, in <module>
    import sabnzbd
  File "/nix/store/awxj5kr0cgg72fxqdcapaa18yvfj8nzy-sabnzbd-3.4.0/sabnzbd/__init__.py", line 91, in <module>
    import sabnzbd.rss as rss
  File "/nix/store/awxj5kr0cgg72fxqdcapaa18yvfj8nzy-sabnzbd-3.4.0/sabnzbd/rss.py", line 35, in <module>
    import sabnzbd.emailer as emailer
  File "/nix/store/awxj5kr0cgg72fxqdcapaa18yvfj8nzy-sabnzbd-3.4.0/sabnzbd/emailer.py", line 36, in <module>
    from sabnzbd.notifier import check_cat
  File "/nix/store/awxj5kr0cgg72fxqdcapaa18yvfj8nzy-sabnzbd-3.4.0/sabnzbd/notifier.py", line 36, in <module>
    from sabnzbd.newsunpack import create_env
  File "/nix/store/awxj5kr0cgg72fxqdcapaa18yvfj8nzy-sabnzbd-3.4.0/sabnzbd/newsunpack.py", line 61, in <module>
    from sabnzbd.sorting import SeriesSorter
  File "/nix/store/awxj5kr0cgg72fxqdcapaa18yvfj8nzy-sabnzbd-3.4.0/sabnzbd/sorting.py", line 25, in <module>
    import guessit
ModuleNotFoundError: No module named 'guessit'
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138800
base-commit: d5bbb6cd0eebd9de4dde88f3bc1c2d418261dffb
