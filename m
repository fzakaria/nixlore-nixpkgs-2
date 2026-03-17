From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Tue, 17 Mar 2026 08:10:27 +0000
Message-ID: <222407.c4073103800@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-4073103800
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@warmdarksea this looks really promising :)
i tried to adapt pleroma derivation for this
```
diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index 33d206419ef1..cbc32f77155f 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -1,6 +1,6 @@
 {
   beam,
-  elixir_1_17,
+  beamMinimal26Packages,
   lib,
   fetchFromGitHub,
   fetchFromGitLab,
@@ -16,7 +16,8 @@
 }:
 
 let
-  beamPackages = beam.packages.erlang_26.extend (self: super: { elixir = elixir_1_17; });
+  beamPackages = beamMinimal26Packages;
+  buildBeamPackages = beamMinimal26Packages.buildBeamPackages;
 in
 beamPackages.mixRelease rec {
   pname = "pleroma";
@@ -30,14 +31,14 @@ beamPackages.mixRelease rec {
     sha256 = "sha256-kW4AcOYHtm8lVXRroDCUM7jY7o39JHx/J/mfy2XfBgs=";
   };
 
+  elixir = beamMinimal26Packages.elixir_1_17;
+  rebar3 = buildBeamPackages.rebar3WithPlugins { plugins = [ ]; };
+
   patches = [ ./Revert-Config-Restrict-permissions-of-OTP-config.patch ];
 ```
but compilation fails of pleroma dependency "cowboy"
```
[onny@nixos:~/projects/nixpkgs]$ nix build -L .#pkgsCross.riscv64.pleroma -j1
warning: Git tree '/home/onny/projects/nixpkgs' has uncommitted changes
cowboy> Running phase: unpackPhase
cowboy> unpacking source archive /nix/store/xp77k4dd3q9c2fvxyg5z6hfczxmkwjik-cowboy-riscv64-unknown-linux-gnu-2.13.0
cowboy> source root is cowboy-riscv64-unknown-linux-gnu-2.13.0
cowboy> Running phase: patchPhase
cowboy> Running phase: updateAutotoolsGnuConfigScriptsPhase
cowboy> Running phase: updateAutotoolsGnuConfigScriptsPhase
cowboy> Running phase: configurePhase
cowboy>  GEN    clean-app
cowboy>  GEN    coverdata-clean
cowboy> Running phase: buildPhase
cowboy>  DEPEND cowboy.d
cowboy> sh: line 1: erl: command not found
cowboy> make[1]: *** [erlang.mk:1658: cowboy.d] Error 127
cowboy> make: *** [erlang.mk:1440: app] Error 2
error: Cannot build '/nix/store/k5rgwfhxfnmc4by8rr3jhi6v8ysfrqds-cowboy-2.13.0-riscv64-unknown-linux-gnu.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/2b37660wzgv0jiln7yg0dxw8gbyss8w2-cowboy-2.13.0-riscv64-unknown-linux-gnu
       Last 14 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/xp77k4dd3q9c2fvxyg5z6hfczxmkwjik-cowboy-riscv64-unknown-linux-gnu-2.13.0
       > source root is cowboy-riscv64-unknown-linux-gnu-2.13.0
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       >  GEN    clean-app
       >  GEN    coverdata-clean
       > Running phase: buildPhase
       >  DEPEND cowboy.d
       > sh: line 1: erl: command not found
       > make[1]: *** [erlang.mk:1658: cowboy.d] Error 127
       > make: *** [erlang.mk:1440: app] Error 2
       For full logs, run:
         nix log /nix/store/k5rgwfhxfnmc4by8rr3jhi6v8ysfrqds-cowboy-2.13.0-riscv64-unknown-linux-gnu.drv
```
do i have to rebuild mix.nix?
