From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: documentation.info.enable broken
Date: Tue, 05 Jan 2021 16:52:25 +0000
Message-ID: <107216.c754758703@nixpkgs.nixlore.dev>
In-Reply-To: <107216@nixpkgs.nixlore.dev>
References: <107216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107216#issuecomment-754758703
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a lead!!!

This is the code I used
```nix
{ pkgs ? import ./. { } }:

with pkgs;
let
  myProfile = writeText "my-profile" ''
    export PATH=$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/sbin:/bin:/usr/sbin:/usr/bin
    export MANPATH=$HOME/.nix-profile/share/man:/nix/var/nix/profiles/default/share/man:/usr/share/man
    export INFOPATH=$HOME/.nix-profile/share/info:/nix/var/nix/profiles/default/share/info:/usr/share/info
  '';
in buildEnv {
  name = "my-packages";
  paths = [
    (runCommand "profile" {} ''
      mkdir -p $out/etc/profile.d
      cp ${myProfile} $out/etc/profile.d/my-profile.sh
    '')
  gnupg
  nixUnstable
  e2fsprogs # has a .info.gz which makes it break
  ];
  pathsToLink = [ "/share/man" "/share/doc" "/share/info" "/bin" "/etc" ];
  extraOutputsToInstall = [ "man" "doc" "info" ];
  postBuild = ''
        if [ -w $out/share/info ]; then
          shopt -s nullglob
          for i in $out/share/info/*.info $out/share/info/*.info.gz; do
              ${texinfo}/bin/install-info --debug $i $out/share/info/dir
          done
        fi
  '';
}

```

gnupg has an .info without a gzip archive, and `e2fsprogs` does. I noticed after adding `--debug` to install-info execution stopped after touching `e2fsprogs`. Here's the example output from the test:
```
debug: reading input file /nix/store/1nv0wl98cdd8z48sy11mjy1z9ccnlvsm-my-packages/share/info/libext2fs.info.gz
install-info: Cannot allocate memory for gzip -d
```

I don't understand what it means, but it appears that on my machine `installi-info` cannot install any `*.info.gz`.

And actually, using `nix-locate info.gz` shows me that it's lesser used if that means anything.

But I still don't understand what `Cannot allocate memory for gzip -d` means, and where that error comes from?
I read the source code a little bit to see what `open_possibly_compressed_file` does.
