From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwgen_secure: fix missing words.txt
Date: Thu, 24 Feb 2022 22:12:03 +0000
Message-ID: <161585.c1050314732@nixpkgs.nixlore.dev>
In-Reply-To: <161585@nixpkgs.nixlore.dev>
References: <161585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161585#issuecomment-1050314732
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @LunNova: github:nixos/nixpkgs/5a91b5d84bb1ca505d0503dc3d06bc3e7307368c#spwgen

Nice, thanks! =D Didn't think of that, d'uh.

> @LunNova:  edit: That's not the problem, spwgen isn't the right attr. It's at pwgen-secure.

Not sure if we're looking at the same package then?
```bash
[2022-02-24 23:09:57] 1 x10an14@home-desktop:~
-> $ pwgen-secure
pwgen-secure: command not found
[2022-02-24 23:10:01] 127 x10an14@home-desktop:~
-> $ nix-locate --top-level spwgen
pwgen-secure.out                                  5,493 x /nix/store/kjbmkx9n0rxf7sggzy3rk12rc36aab4d-pwgen-secure-0.9.1/bin/.spwgen-wrapped
pwgen-secure.out                                    367 x /nix/store/kjbmkx9n0rxf7sggzy3rk12rc36aab4d-pwgen-secure-0.9.1/bin/spwgen
[2022-02-24 23:10:26] 0 x10an14@home-desktop:~
-> $ type -a pwgen-secure
bash: type: pwgen-secure: not found
[2022-02-24 23:10:33] 1 x10an14@home-desktop:~
-> $ type -a spwgen
spwgen is /home/x10an14/.nix-profile/bin/spwgen
spwgen is /run/current-system/sw/bin/spwgen
[2022-02-24 23:10:38] 0 x10an14@home-desktop:~
-> $ spwgen --help
usage: spwgen [ -v ... ] [options] <class> [<class-option>]

options:
    -v          Be verbose.
    -d          Debug mode. Same as -vvvvvvvvvvv
    -t          Show how long it took to generate that password.
    -n=<count>  Generate n passwords.
    -a          Show strength analysis of the generated password

classes:
(....)
```
