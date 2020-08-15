From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hunspell dictionaries require per-user installation.
Date: Sat, 15 Aug 2020 11:42:29 +0000
Message-ID: <95455.c674386591@nixpkgs.nixlore.dev>
In-Reply-To: <95455@nixpkgs.nixlore.dev>
References: <95455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95455#issuecomment-674386591
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does `hunspell -D` output for you? I have a similar configuration as you and have no problem:

```
$ hunspell -D
SEARCH PATH:
.::/home/lukas/.nix-profile/share/hunspell:/etc/profiles/per-user/lukas/share/hunspell:/nix/var/nix/profiles/default/share/hunspell:/run/current-system/sw/share/hunspell:/usr/share/hunspell:/usr/share/myspell:/usr/share/myspell/dicts:/Library/Spelling:/home/lukas/.openoffice.org/3/user/wordbook:/home/lukas/.openoffice.org2/user/wordbook:/home/lukas/.openoffice.org2.0/user/wordbook:/home/lukas/Library/Spelling:/opt/openoffice.org/basis3.0/share/dict/ooo:/usr/lib/openoffice.org/basis3.0/share/dict/ooo:/opt/openoffice.org2.4/share/dict/ooo:/usr/lib/openoffice.org2.4/share/dict/ooo:/opt/openoffice.org2.3/share/dict/ooo:/usr/lib/openoffice.org2.3/share/dict/ooo:/opt/openoffice.org2.2/share/dict/ooo:/usr/lib/openoffice.org2.2/share/dict/ooo:/opt/openoffice.org2.1/share/dict/ooo:/usr/lib/openoffice.org2.1/share/dict/ooo:/opt/openoffice.org2.0/share/dict/ooo:/usr/lib/openoffice.org2.0/share/dict/ooo
AVAILABLE DICTIONARIES (path is not mandatory for -d option):
/run/current-system/sw/share/hunspell/de_DE
/run/current-system/sw/share/hunspell/en_GB
/run/current-system/sw/share/hunspell/en_US
$ grep hunspell /etc/nixos/configuration.nix 
    hunspellDicts.de-de hunspellDicts.en-gb-large hunspellDicts.en-us hunspell
$ nix-env -q | grep hunspell # no hunspell in env
$
```

I'm on unstable:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.53, NixOS, 20.09pre237781.32b46dd897a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre237781.32b46dd897a"`
 - channels(lukas): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Not sure if there is something else wrong or it's a bug that has been fixed. If you are comfortable with it, you could try updating to unstable. I'm however not sure if it's reversible in your case (it usually is unless there is a nix update then it is possible you won't be able to go back).
