From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/biboumi: init
Date: Tue, 01 Sep 2020 20:38:50 +0000
Message-ID: <94917.c685119434@nixpkgs.nixlore.dev>
In-Reply-To: <94917@nixpkgs.nixlore.dev>
References: <94917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94917#issuecomment-685119434
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're still having a problem.

The ofborg error is coming from the default hostname.

```diff
diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
index 0c90d46cabf..9d713ba1ebf 100644
--- a/nixos/modules/services/networking/biboumi.nix
+++ b/nixos/modules/services/networking/biboumi.nix
@@ -58,7 +58,6 @@ in
           };
           options.hostname = mkOption {
             type = types.str;
-            default = "biboumi.${config.networking.domain}";
             example = "biboumi.example.org";
             description = ''
               The hostname served by the XMPP gateway.
```

Fixes it.

I now have another strange doc-related error when deploying this on top of the current `nixos-unstable`, ie. `c59ea8b8a0e7`:

```
building Nix...
building the system configuration...
error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-seldon-20.09.git.73152f0e68eM' at nixpkgs/nixos/modules/system/activation/top-level.nix:95:5:
while evaluating the attribute 'system.activationScripts.script' at nixpkgs/nixos/modules/system/activation/activation-script.nix:68:9:
while evaluating 'textClosureMap' at nixpkgs/lib/strings-with-deps.nix:70:35, called from nixpkgs/nixos/modules/system/activation/activation-script.nix:89:18:
while evaluating 'id' at nixpkgs/lib/trivial.nix:14:5, called from undefined position:
while evaluating the attribute 'text' at nixpkgs/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at nixpkgs/lib/strings-with-deps.nix:77:38:
while evaluating the attribute 'sources' of the derivation 'etc' at nixpkgs/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at nixpkgs/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at undefined position:
while evaluating 'g' at nixpkgs/lib/attrsets.nix:276:19, called from undefined position:
while evaluating anonymous function at nixpkgs/lib/modules.nix:98:72, called from nixpkgs/lib/attrsets.nix:279:20:
while evaluating the attribute 'value' at nixpkgs/lib/modules.nix:461:9:
while evaluating the option `environment.etc.dbus-1.source':
while evaluating the attribute 'mergedValue' at nixpkgs/lib/modules.nix:493:5:
while evaluating anonymous function at nixpkgs/lib/modules.nix:495:17, called from nixpkgs/lib/modules.nix:495:12:
while evaluating 'check' at nixpkgs/lib/types.nix:251:15, called from nixpkgs/lib/modules.nix:495:22:
while evaluating the attribute 'serviceDirectories' of the derivation 'dbus-1' at nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating anonymous function at nixpkgs/lib/types.nix:263:14, called from undefined position:
while evaluating the attribute 'value' at nixpkgs/lib/modules.nix:506:27:
while evaluating anonymous function at nixpkgs/lib/modules.nix:495:17, called from nixpkgs/lib/modules.nix:495:12:
while evaluating 'check' at nixpkgs/lib/types.nix:251:15, called from nixpkgs/lib/modules.nix:495:22:
while evaluating the attribute 'passAsFile' of the derivation 'system-path' at nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-manpages' at nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'manual-olinkdb' at nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'nixos-manual-combined' at nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'generated-docbook' at nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'buildCommand' of the derivation 'options-docbook.xml' at nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
in 'toFile': the file 'options.xml' cannot refer to derivation outputs, at nixpkgs/nixos/lib/make-options-doc/default.nix:89:16
```

I tried removing all the links & derivations mention in the options defaults & doc without any effect. This is the first time I'm working with `freeformType`, I guess the problem is somehow linked to that. I'll have a further look tomorrow night.

In the meantime, feel free to pull your hair as well on this one :P
