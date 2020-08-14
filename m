From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hunspell dictionaries require per-user installation.
Date: Fri, 14 Aug 2020 21:23:04 +0000
Message-ID: <95455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95455
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Hunspell cannot find dictionaries that installed globally without a problem.
I have added the following packages to the global package configuration, and they show as installed (e.g. the docs for the dictionaries show up in `/run/current-system/sw/share/doc/`).
```
hunspell
hunspellDicts.en-us
hunspellDicts.en-us-large
```
Output:
```
 $ ls /run/current-system/sw/share/doc/hun* -l
lrwxrwxrwx 1 root root 149 Dec 31  1969 /run/current-system/sw/share/doc/hunspell-dict-en-us-large-wordlist-2018.04.16.txt -> /nix/store/5k4qp490w6gd5gqwb341cjg1q0z0z596-hunspell-dict-en-us-large-wordlist-2018.04.16/share/doc/hunspell-dict-en-us-large-wordlist-2018.04.16.txt
lrwxrwxrwx 1 root root 137 Dec 31  1969 /run/current-system/sw/share/doc/hunspell-dict-en-us-wordlist-2018.04.16.txt -> /nix/store/l6nyzg1m4g5zdrx6iv0yvlj6zr1kc24i-hunspell-dict-en-us-wordlist-2018.04.16/share/doc/hunspell-dict-en-us-wordlist-2018.04.16.txt
$ ls /nix/store/5k4qp490w6gd5gqwb341cjg1q0z0z596-hunspell-dict-en-us-large-wordlist-2018.04.16/share/hunspell/ /nix/store/l6nyzg1m4g5zdrx6iv0yvlj6zr1kc24i-hunspell-dict-en-us-wordlist-2018.04.16/share/hunspell/
/nix/store/5k4qp490w6gd5gqwb341cjg1q0z0z596-hunspell-dict-en-us-large-wordlist-2018.04.16/share/hunspell/:
en_US.aff  en_US.dic

/nix/store/l6nyzg1m4g5zdrx6iv0yvlj6zr1kc24i-hunspell-dict-en-us-wordlist-2018.04.16/share/hunspell/:
en_US.aff  en_US.dic

$ hunspell -D
SEARCH PATH:
.::/home/calvertvl/.nix-profile/share/hunspell:/etc/profiles/per-user/calvertvl/share/hunspell:/nix/var/nix/profiles/default/share/hunspell:/run/current-system/sw/share/hunspell:/usr/share/hunspell:/usr/share/myspell:/usr/share/myspell/dicts:/Library/Spelling:/home/calvertvl/.openoffice.org/3/user/wordbook:/home/calvertvl/.openoffice.org2/user/wordbook:/home/calvertvl/.openoffice.org2.0/user/wordbook:/home/calvertvl/Library/Spelling:/opt/openoffice.org/basis3.0/share/dict/ooo:/usr/lib/openoffice.org/basis3.0/share/dict/ooo:/opt/openoffice.org2.4/share/dict/ooo:/usr/lib/openoffice.org2.4/share/dict/ooo:/opt/openoffice.org2.3/share/dict/ooo:/usr/lib/openoffice.org2.3/share/dict/ooo:/opt/openoffice.org2.2/share/dict/ooo:/usr/lib/openoffice.org2.2/share/dict/ooo:/opt/openoffice.org2.1/share/dict/ooo:/usr/lib/openoffice.org2.1/share/dict/ooo:/opt/openoffice.org2.0/share/dict/ooo:/usr/lib/openoffice.org2.0/share/dict/ooo
AVAILABLE DICTIONARIES (path is not mandatory for -d option):
$ ls /run/current-system/sw/share/hunspell
ls: cannot access '/run/current-system/sw/share/hunspell': No such file or directory
$
```
**Expected behavior**
Hunspell should be able to see at least one of the two en-US dictionaries, e.g. these files should be visible:
```
$ ls /run/current-system/sw/share/hunspell -d
/run/current-system/sw/share/hunspell/
$ ls /run/current-system/sw/share/hunspell
en_US.aff  en_US.dic
```
** Workaround**

Note that the following command seems to work to install it in the user-profile (for either of the dictionaries), but must be run per-user, e.g. with:
```
$ nix-env -iA nixos.hunspellDicts.en-us
```
It is not possible to install both in parallel for the same user:
```
$ nix-env -iA nixos.hunspellDicts.en-us-large
installing 'hunspell-dict-en-us-large-wordlist-2018.04.16'
building '/nix/store/ps7cjjfykwrr1ky9xhdxandr32c709ia-user-environment.drv'...
error: packages '/nix/store/l6nyzg1m4g5zdrx6iv0yvlj6zr1kc24i-hunspell-dict-en-us-wordlist-2018.04.16/share/myspell/dicts/en_US.aff' and '/nix/store/5k4qp490w6gd5gqwb341cjg1q0z0z596-hunspell-dict-en-us-large-wordlist-2018.04.16/share/myspell/dicts/en_US.aff' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/ps7cjjfykwrr1ky9xhdxandr32c709ia-user-environment.drv' failed with exit code 1
error: build of '/nix/store/ps7cjjfykwrr1ky9xhdxandr32c709ia-user-environment.drv' failed
$
```
I would normally expect the same error to occur at the system level.

**Additional context**
I'm trying to get spellchecking to work in LibreOffice, but if the command-line `hunspell` cannot find the libraries, I don't expect LibreOffice to do so.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.58, NixOS, 20.03.2791.05195accdc5 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2791.05195accdc5"`
 - channels(calvertvl): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - hunspell
  - libreoffice-fresh
  - hunspellDicts.en-us
  - hunspellDicts.en-us-large
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95455
