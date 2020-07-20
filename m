From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Mon, 20 Jul 2020 16:51:37 +0000
Message-ID: <92621.rc457553818@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc454188170@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc454188170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r457553818
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.settings.MusicFolder}' '${cfg.musicFolderPermissions}' '${cfg.user}' '${cfg.group}' - -"
> +    ];
> +
> +    environment.etc."navidrome/settings.json".text = builtins.toJSON (cfg.settings // {
> +      # These settings are always overwritten by NixOS i.e. they are not settable

You should really drop the part about converting `settings.Port`: navidrome can handle numeric values just fine, there's no need to convert it to a string.

Also, a nice thing would be to add the test to the list in `nixos/tests/all-test.nix` list and link it to the package expression.  Try something like this
```patch
--- a/pkgs/servers/misc/navidrome/default.nix
+++ b/pkgs/servers/misc/navidrome/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, ffmpeg, ffmpegSupport ? true, makeWrapper }:
+{ stdenv, fetchurl, ffmpeg, ffmpegSupport ? true, makeWrapper, nixosTests }:
 
 with stdenv.lib;
 
@@ -26,6 +26,8 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/navidrome \
       --prefix PATH : ${makeBinPath (optional ffmpegSupport ffmpeg)}
   '';
+
+  passthru.tests.navidrome = nixosTests.navidrome;
   
   meta = {
     description = "Navidrome Music Server and Streamer compatible with Subsonic/Airsonic";
```
In this way @GrahamcOfBorg will run the test automatically next time you update the package.
