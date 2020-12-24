From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Thu, 24 Dec 2020 20:55:45 +0000
Message-ID: <101864.c751025468@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-751025468
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I've only recently started using nix. I've been working on this a little bit and I think I've narrowed down exactly where the issue lies. First I've updated the nordvpn version to the latest because it will complain if it isn't the latest. Here is my first file `nordvpnd.nix` that combines all the stuff from this thread so far:
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;
let
  nordvpn = stdenv.mkDerivation {
      name = "nordvpn";

      src = fetchurl {
        url = "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn_3.8.8_amd64.deb";
        sha256 = "0v6r3wwnsk5pdjr188nip3pjgn1jrn5pc5ajpcfy6had6b3v4dwm";
      };

      nativeBuildInputs = [ dpkg ];

      phases = [ "unpackPhase" "installPhase" "fixupPhase" "distPhase" ];

      unpackPhase = "dpkg -x $src unpacked";

      installPhase = ''
        mkdir -p $out/usr
        cp -r unpacked/* $out/
        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/usr/bin/nordvpn
        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/usr/sbin/nordvpnd
      '';

      dontPatchShebangs = true;
      dontStrip = true;
      dontPatchELF = true;
      dontAutoPatchelf = true;

  };
in pkgs.buildFHSUserEnvBubblewrap {
  name = "nordvpnd";
  targetPkgs = pkgs: [ nordvpn ];
  runScript = "${nordvpn}/usr/sbin/nordvpnd";
}
```
So if you take that file and place it somewhere and execute `nix-build nordvpnd.nix` as `root` and then run `./result/bin/nordvpnd` you should see the error first:
```
Error on listening to UNIX domain socket: listen unix /run/nordvpn/nordvpnd.sock: bind: no such file or directory`
```
It looks like they've updated the located of the socket so you will have to `mkdir /run/nordvpn` and rerun again to get:
```
open /var/lib/nordvpn/data/settings.dat: read-only file system
```
If you run it mutliple times you might also run into:
```
Error on listening to UNIX domain socket: listen unix /run/nordvpn/nordvpnd.sock: bind: address already in use
```
in which case you can you can just remove `/run/nordvpn/nordvpnd.sock` and run it again. Ok, now that we have everything set up here is where this becomes an issue. When you unpack nordvpn with `dpkg -x $src unpacked` you can see that it contains 3 folders `etc`, `usr`, and `var`. Now if you look at the `pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix` for the `buildFHSUserEnvBubblewrap` command you will notice this script in the `bwrapCmd`:
```
for i in ${env}/*; do
  path="/''${i##*/}"
  if [[ $path == '/etc' ]]; then
    continue
  fi
  echo $i $path
  ro_mounts+=(--ro-bind "$i" "$path")
  blacklist+=("$path")
done
```
Where `env` is the bubble wrapped filesystem. Essentially this means that any folder that is created by the package, in our case we create a `/var/`. will be marked as readonly and therefore can't be written to. So unfortunately seems like and edge case that isn't handled with BubbleWrap so I don't think that's going to work. If we can't bubble wrap though it is possible to just manually move the files that are required onto our "host" system. Consider the following file which is essentially the above one without the bubblewrap (I called this one `nordvpn.nix`)
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;
stdenv.mkDerivation {
    name = "nordvpn";

    src = fetchurl {
      url = "https://repo.nordvpn.com/deb/nordvpn/debian/pool/main/nordvpn_3.8.8_amd64.deb";
      sha256 = "0v6r3wwnsk5pdjr188nip3pjgn1jrn5pc5ajpcfy6had6b3v4dwm";
    };

    nativeBuildInputs = [ dpkg ];

    phases = [ "unpackPhase" "installPhase" "fixupPhase" "distPhase" ];

    unpackPhase = "dpkg -x $src unpacked";

    installPhase = ''
      mkdir -p $out/usr
      cp -r unpacked/* $out/
      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/usr/bin/nordvpn
      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $out/usr/sbin/nordvpnd
    '';

}
```
After that you can run `nix-build nordvpn.nix` and you will again get your `result` folder that has all the required files. You can execute `./result/usr/sbin/nordvpnd` to get the daemon running and then if you get complaints such as:
```
retrieving public key from vault: error reading file: open /var/lib/nordvpn/data//rsa-key-1.pub: no such file or directory
```
You can just copy the file manually like so:
```
cp result/var/lib/nordvpn/data/rsa-key-1.pub /var/lib/nordvpn/data/
```
and then re-run the `./result/usr/sbin/nordvpnd` command. Or just copy the entire `result/var/lib/nordvpn` over. I've got `nordvpnd` running but I've still not been able to get is to connect, although it does allow me to login to my account. If I run `./result/usr/sbin/nordvpnd` in one terminal and try to connect with `./result/usr/bin/nordvpn connect` in another one the daemon will print out all of the commands but in the client window it says it fails. This part is starting to get beyond me so I'll probably give up here.  I've spent quite a bit of time tinkering and hopefully this will help someone else who's trying to take a full stab at this problem better understand the issue.
