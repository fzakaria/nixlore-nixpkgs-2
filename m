From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deck: add updateScript
Date: Sun, 13 Aug 2023 11:51:08 +0000
Message-ID: <248533.rc1292769190@nixpkgs.nixlore.dev>
In-Reply-To: <248533.rc1292711548@nixpkgs.nixlore.dev>
References: <248533@nixpkgs.nixlore.dev> <248533.rc1292711548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248533#discussion_r1292769190
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/update.sh b/pkgs/applications/networking/deck/update.sh
> @@ -0,0 +1,20 @@
> [...]
> +fi
> +
> +CURRENT_HASH=$(sed -nE 's/\s*short_hash = "(.*)".*/\1/p' ./default.nix)
> +NEW_HASH=$(curl -s https://api.github.com/repos/kong/deck/tags | jq -rc '.[] | select(.name=="$DECK_LATEST_VERSION")|.commit.sha' | head -c 7 -)
> +
> +sed -i "s|$CURRENT_HASH|$NEW_HASH|" "./default.nix"
> +
> +update-source-version deck "${DECK_LATEST_VERSION//v/}"

It's still failing:
```
--- SHOWING ERROR LOG FOR deck-1.25.0 ----------------------

this path will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/5w53jaz6408yak154x0qii1xchmknjlv-common-updater-scripts
copying path '/nix/store/5w53jaz6408yak154x0qii1xchmknjlv-common-updater-scripts' from 'https://cache.nixos.org'...
error: cannot evaluate a function that has an argument without a value ('buildGoModule')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.

       at /home/joerg/git/nixpkgs/pkgs/applications/networking/deck/default.nix:1:3:

            1| { buildGoModule, lib, installShellFiles, fetchFromGitHub }:
             |   ^
            2| let
error: cannot evaluate a function that has an argument without a value ('buildGoModule')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.

       at /home/joerg/git/nixpkgs/pkgs/applications/networking/deck/default.nix:1:3:

            1| { buildGoModule, lib, installShellFiles, fetchFromGitHub }:
             |   ^
            2| let
error: cannot evaluate a function that has an argument without a value ('buildGoModule')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.

       at /home/joerg/git/nixpkgs/pkgs/applications/networking/deck/default.nix:1:3:

            1| { buildGoModule, lib, installShellFiles, fetchFromGitHub }:
             |   ^
            2| let
update-source-version: error: Could not find attribute 'deck'!


--- SHOWING ERROR LOG FOR deck-1.25.0 ----------------------
The update script for deck-1.25.0 failed with exit code 1
Traceback (most recent call last):
  File "/home/joerg/git/nix-update/bin/nix-update", line 12, in <module>
    main()
  File "/home/joerg/git/nix-update/nix_update/__init__.py", line 287, in main
    package = update(options)
              ^^^^^^^^^^^^^^^
  File "/home/joerg/git/nix-update/nix_update/update.py", line 321, in update
    run(
  File "/home/joerg/git/nix-update/nix_update/utils.py", line 36, in run
    return subprocess.run(
           ^^^^^^^^^^^^^^^
  File "/nix/store/9hwaihb8rhlvq8s7xq11m204jp51h6xi-python3-3.11.4/lib/python3.11/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix-shell', '/home/joerg/git/nixpkgs/maintainers/scripts/update.nix', '--argstr', 'package', 'deck']' returned non-zero exit status 1.

```
