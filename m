From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cryptomator FUSE mounts result in segfault
Date: Sun, 12 Dec 2021 09:03:37 +0000
Message-ID: <150391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150391
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I used to be able to run this quite easily, but it seems this package got broken in later version.
The error that appears after entering the correct password (when opening Cryptomator in console):
```09:56:04.009 [App Scheduled Executor 02] INFO  o.c.common.settings.SettingsProvider - Settings saved to /home/peter/.config/Cryptomator/settings.json
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007f4a403c8189, pid=16028, tid=16311
#
# JRE version: OpenJDK Runtime Environment (17.0.1+12) (build 17.0.1+12-nixos)
# Java VM: OpenJDK 64-Bit Server VM (17.0.1+12-nixos, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-amd64)
# Problematic frame:
# C  [jffi1147876796803623234.so+0x7189]
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/q0881awy50g4srnnwasci37y2jk5sf99-systemd-249.5/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /home/peter/Projects/Trash/cryptomator/core.16028)
#
# An error report file with more information is saved as:
# /home/peter/Projects/Trash/cryptomator/hs_err_pid16028.log
#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
#
[1]    16028 abort (core dumped)  cryptomator
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. open Cryptomator (in console by typing `cryptomator`)
2. make a volume if you don't have one already
3. enter password and unlock
4. watch it crash

### Expected behavior
Volume has been mounted and I can use it.

### Additional context
I thought maybe upgrading Cryptomator would help, but it results in the same error. My current WIP nix package update:
```nix
{ lib
, stdenv
, fetchFromGitHub
, autoPatchelfHook
, fuse
, packer
, maven3
, openjdk17
, jre
, makeWrapper
, glib
, wrapGAppsHook
}:

let
  pname = "cryptomator";
  version = "1.6.4";

  src = fetchFromGitHub {
    owner = "cryptomator";
    repo = "cryptomator";
    rev = version;
    sha256 = "15pp4fg8q2b9p9zcqqb8lfp3hr5170yj3md5qc9i3lx0dn58qd2i";
  };

  # perform fake build to make a fixed-output derivation out of the files downloaded from maven central (120MB)
  deps = stdenv.mkDerivation {
    name = "cryptomator-${version}-deps";
    inherit src;

    nativeBuildInputs = [ openjdk17 maven3 ];

    preConfigure = ''
      sed '/isKeyLocked/c\//removed temporarily (do we have old OpenJFX on Nix?)' -i  src/main/java/org/cryptomator/ui/controls/SecurePasswordField.java
    '';

    buildPhase = ''
      mvn -Plinux package -Dmaven.repo.local=$out/.m2
    '';

    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
    installPhase = ''
      find $out/.m2 -type f -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' -delete
      find $out/.m2 -type f -iname '*.pom' -exec sed -i -e 's/\r\+$//' {} \;
    '';

    outputHashAlgo = "sha256";
    outputHashMode = "recursive";
    outputHash = "0qp9z2di31dx24s62kb8py93payjbifs4j7727myvz9pss4vv2j2";
  };

in
stdenv.mkDerivation rec {
  inherit pname version src;

  preConfigure = ''
    sed '/isKeyLocked/c\//removed temporarily (do we have old OpenJFX on Nix?)' -i  src/main/java/org/cryptomator/ui/controls/SecurePasswordField.java
  '';
  buildPhase = ''
    mvn -Plinux package --offline -Dmaven.repo.local=${deps}/.m2
  '';
  installPhase = ''
    mkdir -p $out/bin $out/libs $out/mods
    # moving over all libs
    cp -r target/mods/* $out/mods
    cp target/cryptomator-1.6.4.jar $out/mods
    cp -r target/libs/* $out/libs

    makeWrapper ${jre}/bin/java $out/bin/cryptomator \
      --add-flags "-p '$out/mods'" \
      --add-flags "-classpath '$out/libs/*'" \
      --add-flags "-Dcryptomator.settingsPath='~/.config/Cryptomator/settings.json'" \
      --add-flags "-Dcryptomator.ipcSocketPath='~/.config/Cryptomator/ipc.socket'" \
      --add-flags "-Dcryptomator.logDir='~/.local/share/Cryptomator/logs'" \
      --add-flags "-Dcryptomator.mountPointsDir='~/.local/share/Cryptomator/mnt'" \
      --add-flags "-Djdk.gtk.version=3" \
      --add-flags "-Xss20m" \
      --add-flags "-Xmx512m" \
      --add-flags "-m org.cryptomator.desktop/org.cryptomator.launcher.Cryptomator" \
      --prefix PATH : "$out/usr/share/cryptomator/libs/:${lib.makeBinPath [ jre glib ]}" \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ fuse ]}" \
      --set JAVA_HOME "${jre.home}"

    # install desktop entry and icons
    cp -r ${src}/dist/linux/appimage/resources/AppDir/usr/* $out/
  '';

  nativeBuildInputs = [ autoPatchelfHook maven3 makeWrapper wrapGAppsHook openjdk17 ];
  buildInputs = [ fuse packer jre glib ];

  meta = with lib; {
    description = "Free client-side encryption for your cloud files";
    homepage = "https://cryptomator.org";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ bachp ];
    platforms = platforms.linux;
  };
}
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 ✘ peter@stoeptegel3  ~/Projects/Trash/cryptomator   nixos-test ±  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4438.5854a24cfcc, nixos-unstable-22.05pre335103.6daa4a5c045"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150391
