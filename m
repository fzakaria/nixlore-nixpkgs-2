From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Sat, 14 Aug 2021 21:32:43 +0000
Message-ID: <102547.c898961165@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-898961165
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone gotten Catia to work with pipewire yet? Qjackctl works fine here, but Catia fails to connect to JACK and prints this to stderr:
```
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
```

This happens both with and without pw-jack.

I've seen non-NixOS users run Catia successfully, so I'm wondering if this is nixpkgs specific.

*Edit 1:*
This seems to be due to the postPatch in cadence/default.nix, which uses `lib.makeLibraryPath [libjack2]`. That returns a libjack2 path, not a Pipewire one (for example `/nix/store/630fncwq2wdw89j3mw9b8vcjwaw0b9p5-libjack2-1.9.17/lib`, whereas qjackctl links in `/run/current-system/sw/lib/pipewire/libjack.so.0`, according to ldd)

*Edit 2:*
The following quick hack makes catia work. I have no idea what a clean solution to this would look like.

```diff
diff --git i/pkgs/applications/audio/cadence/default.nix w/pkgs/applications/audio/cadence/default.nix
index 62bf32eb71d..d6998bd47a3 100644
--- i/pkgs/applications/audio/cadence/default.nix
+++ w/pkgs/applications/audio/cadence/default.nix
@@ -11,6 +11,7 @@
 , makeWrapper
 , mkDerivation
 , python3
+, pipewire
 }:
 #ladish missing, claudia can't work.
 #pulseaudio needs fixes (patchShebangs .pa ...)
@@ -39,7 +40,7 @@ mkDerivation rec {
   ];
 
   postPatch = ''
-      libjackso=$(realpath ${lib.makeLibraryPath [libjack2]}/libjack.so.0);
+      libjackso=$(realpath ${lib.makeLibraryPath [pipewire.jack]}/libjack.so.0);
       substituteInPlace ./src/jacklib.py --replace libjack.so.0 $libjackso
       substituteInPlace ./src/cadence.py --replace "/usr/bin/pulseaudio" \
         "${lib.makeBinPath[pulseaudioFull]}/pulseaudio"
```

*Edit 3:*
Baudline is similarly broken due to its use of makeLibraryPath.
