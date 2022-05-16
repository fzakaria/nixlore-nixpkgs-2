From: "srb623" <srb623@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please add the following troubleshooting information re HOME directory to your documentation or wiki entry
Date: Mon, 16 May 2022 06:05:02 +0000
Message-ID: <173229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173229
X-GitHub-Login: srb623
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Wish to add some documentation to the README file to provide troubleshooting information on HOME issues in ccache


### Steps to reproduce
Run ccache in a derivation with the HOME variable NOT set appropriately and it will terminate with an error regarding '/homeless-shelter' not found.


## Technical details
Was advised to fork the repository and submit a pull request but did not know how to do this - sorry - so wish to contribute my experience troubleshooting a ccache issue - then others will be able to resolve it a lot quicker.  So can the following (or similar) be added as a troubleshooting home issues section ?

   #
   #Now we must set attributes to apply to the compiler caching software.  We
   #ensure that the cache is compressed, that it is using the cache directory
   #from the settings and that the mask is is set appropriately.
   #
   export CCACHE_COMPRESS=1

   export CCACHE_DIR=(toString config.programs.ccache.cacheDir)

   export CCACHE_UMASK=007

   #
   #Now we need to set HOME to something, as by default, in a sandbox, it will
   #be set to /homeless-shelter.  So we set it equal to the Nix cache directory.
   #
   export HOME="$CCACHE_DIR"     #"(toString config.programs.ccache.cacheDir)"

These are the settings to be applied in the 'preConfigure' phase and then ccache will build the software and the cache directory and files will also be created/used.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

these paths will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/pbh7amf03i8fj84x5gh5dw2ir6g20w04-bash-interactive-5.1-p8-dev
copying path '/nix/store/pbh7amf03i8fj84x5gh5dw2ir6g20w04-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.115, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337526.8b3398bc758"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Hopefully I have provided enough information and you find it useful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173229
