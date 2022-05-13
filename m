From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Fri, 13 May 2022 20:54:14 +0000
Message-ID: <172413.rc872825165@nixpkgs.nixlore.dev>
In-Reply-To: <172413.rc872622166@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev> <172413.rc872622166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#discussion_r872825165
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/strip-nondeterminism/default.nix b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
> @@ -36,5 +36,6 @@ buildPerlPackage rec {
>      homepage = "https://reproducible-builds.org/";
>      license = licenses.gpl3;
>      maintainers = with maintainers; [ pSub ];
> +    mainProgram = "strip-nondeterminism";

Unfortunately `buildPerlPackages` seems to mess with `pname`, so `nix run` basically doesn't work on anything in `perlPackages` by default :(

```console
~/C/nixpkgs on perlPackages-mainProgram
❯ nix eval -f . perlPackages.strip-nondeterminism.pname
"perl5.34.1-strip-nondeterminism"
```
