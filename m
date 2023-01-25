From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Wed, 25 Jan 2023 18:28:29 +0000
Message-ID: <212328.rc1087022983@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1086400608@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1086400608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1087022983
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,399 @@
> [...]
> +          shellFixes = [
> +            "src/third_party/dart/tools/sdks/dart-sdk/bin/dart2js"
> +            "src/flutter/tools/gn"
> +          ];
> +
> +          patches = [
> +            ./gn.patch # Disables angle tests via gn
> +            ./atk-object.patch # Fixes redeclaration issue (https://github.com/flutter/engine/pull/36056)

yepp, lets just keep this for now. updating should be automated (derive deps.nix from the DEPS file), at least as a future goal. see also https://github.com/input-output-hk/gclient2nix/blob/master/gclient2nix.py and https://chromium.googlesource.com/chromium/tools/depot_tools/+/refs/heads/main/gclient_eval.py
