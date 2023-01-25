From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Wed, 25 Jan 2023 17:00:58 +0000
Message-ID: <212328.rc1086911164@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1086400608@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1086400608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1086911164
X-GitHub-Login: RossComputerGuy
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

If we do change versions, we also have a lot of deps to change in `deps.nix`.
