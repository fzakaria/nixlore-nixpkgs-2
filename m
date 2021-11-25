From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoclue2: add geoclue2-with-demo-agent to be cached
Date: Thu, 25 Nov 2021 17:56:02 +0000
Message-ID: <122787.c979391697@nixpkgs.nixlore.dev>
In-Reply-To: <122787@nixpkgs.nixlore.dev>
References: <122787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122787#issuecomment-979391697
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Sorry for the delay, I've been very busy lately 😅

---
We could indeed remove the `withDemoAgent` option from the [geoclue library derivation](
    https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/geoclue/default.nix
), and thus always build geoclue with its demo agent, even if not used:

```diff
 { lib
 , stdenv
 …
-, withDemoAgent ? false
 }:
```
```diff
   buildInputs = [
     glib
     json-glib
     libsoup
     avahi
-  ] ++ lib.optionals withDemoAgent [
-    libnotify gdk-pixbuf
+    libnotify
+    gdk-pixbuf
   ]
```
```diff
   mesonFlags = [
     "-Dsystemd-system-unit-dir=${placeholder "out"}/etc/systemd/system"
-    "-Ddemo-agent=${lib.boolToString withDemoAgent}"
     "-Dsysconfdir_install=${placeholder "out"}/etc"
     "-Dmozilla-api-key=5c28d1f4-9511-47ff-b11a-2bef80fc177c"
     "-Ddbus-srv-user=geoclue"
     "-Ddbus-sys-dir=${placeholder "out"}/share/dbus-1/system.d"
   ]
```
```diff
@@ nixos/modules/services/desktops/geoclue2.nix @@
 let
-  # the demo agent isn't built by default, but we need it here
-  package = pkgs.geoclue2.override { withDemoAgent = config.services.geoclue2.enableDemoAgent; };
+  package = pkgs.geoclue2;
```
---
We must however retain the `enableDemoAgent` option in the [geoclue2 module](
    https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/desktops/geoclue2.nix
), to keep the associated systemd service optional, as it is not needed e.g. when your desktop environment already provides its own agent:

```nix
      enableDemoAgent = mkOption {
        type = types.bool;
        default = true;
        description = ''
          Whether to use the GeoClue demo agent. This should be
          overridden by desktop environments that provide their own
          agent.
        '';
      };
```
```nix
    systemd.user.services = mkIf cfg.enableDemoAgent {
      geoclue-agent = {
        …
```
---
I'm not sure if this is the best solution, though.

There really seem to be two distinct use cases for the library:
- with its demo agent, which you'll then always want built with the library and run as a systemd service
- without its demo agent, e.g. because you're using your desktop environment's agent instead, in which case you'll never want the demo agent's systemd service activated, and thus will never need the demo agent itself built at all

Therefore, the current two options (`withDemoAgent` in the library derivation and `enableDemoAgent` in the service module) seem relevant to me, as they are tightly coupled in usage.

What are your thoughts?
