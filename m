From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk: 1.1.9 -> 1.2.2
Date: Wed, 23 Aug 2023 21:49:00 +0000
Message-ID: <242484.c1690690915@nixpkgs.nixlore.dev>
In-Reply-To: <242484@nixpkgs.nixlore.dev>
References: <242484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242484#issuecomment-1690690915
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the inactivity, I was working on my thesis and forgot about this PR.

I have tried to package the flutter version, but I can't get `flutter.buildflutterApplication` to work.

We should merge this with `sciter` and figure out `flutter` on a followup PR since `rustdesk` has been outdated for a while now.

I leave this here if someone wants to pick up the `flutter` side:

For reference, when using `buildFlutterApplication` I get a TLS error. I am not sure if this is a problem of my network or how I am using `buildFlutterApplication`. Any insight on what may be the issue is welcome:
```nix
flutter.buildFlutterApplication rec {
   pname = "rustdesk";
   version = "1.2.2";
   src = fetchFromGitHub {
     owner = "rustdesk";
     repo = "rustdesk";
     rev = version;
     hash = "sha256-fgdhPBrC8HuuEKorzG9hY4K3KVwB8hENtE3RM5agGWk=";
   };

   sourceRoot = "${src.name}/flutter";
   depsListFile = ./deps.json;

   vendorHash = "sha256-cdMO+tr6kYiN5xKXa+uTMAcFf2C75F3wVPrn21G4QPQ=";
 }
```
```
these 4 derivations will be built:
  /nix/store/nz1ammqkjwc7njsz0y26lf4hzcqgn28d-rustdesk-1.2.2-dart-deps.drv
  /nix/store/03djg7nqfwks8r4zwwbx60kaanb5j59v-rustdesk-1.2.2-dart-deps-setup-hook.drv
  /nix/store/wz3jl0vyw8369n7fvwhvd7f7z4m9l02r-rustdesk-1.2.2-dart-deps-list.json.drv
  /nix/store/v180f1p8afl5qq1w0rbgbncyrf7pkjy7-rustdesk-1.2.2.drv
building '/nix/store/nz1ammqkjwc7njsz0y26lf4hzcqgn28d-rustdesk-1.2.2-dart-deps.drv'...
unpacking sources
unpacking source archive /nix/store/91p4hykgfsy22gbwvzz55dg1395i9ncv-source
source root is source/flutter
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
installing
Generating dependency derivation...
Resolving dependencies...
Got TLS error trying to find package ffigen at https://pub.dev.
```
