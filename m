From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs dired-x.info is not symlinked in profile
Date: Sun, 09 Jul 2023 02:44:05 +0000
Message-ID: <242394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242394
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The emacs package installs about 66 info files into `$out/share/info`. All of them are then symlinked into the system (or home) profile at, e.g., `/run/current-system/sw/share/info` **except** for `dired-x.info`. The Emacs manual (`emacs.info`) and the source file both reference this manual, but it's not to be found in the info directory.

### Steps To Reproduce
Something like this, I guess…

1. `environment.systemPackages = [ pkgs.emacs29 ];`
2. `nixos-rebuild build`
3. `ls result/sw/share/info | grep dir` shows only `dir`
4. `ls $(dirname $(readlink result/sw/share/info/emacs.info.gz)) | grep dir` shows `dir` and `dired-x.info.gz`

### Expected behavior

The output of step 3 should also contain `dired-x.info.gz`.

### Additional context
It occurred to me that the filename beginning with the letters `dir` may not be a coincidence. We exclude the dir file from the profile, generating it instead. Indeed, the relevant part of [`builder.pl`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/buildenv/builder.pl#L125)  seems to be:
```pl
    # Urgh, hacky...
    return if
        $relName eq "/propagated-build-inputs" ||
        $relName eq "/nix-support" ||
        $relName =~ /info\/dir/ ||                # <---------- HERE ----------
        ( $relName =~ /^\/share\/mime\// && !( $relName =~ /^\/share\/mime\/packages/ ) ) ||
        $baseName eq "perllocal.pod" ||
        $baseName eq "log" ||
        ! (hasPathsToLink($relName) || isInPathsToLink($relName));
```
The commented line is intended to exclude `info/dir` but also ends up excluding `info/dired-x.info.gz`. I'm not sure, is something like `$relName =~ /info\/dir$/` appropriate?

### Notify maintainers

@edolstra wrote that part of `builder.pl`

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.20230605.1e13eca`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - channels(league): `""`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242394
