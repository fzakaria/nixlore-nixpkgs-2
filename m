From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Wed, 13 Sep 2023 13:15:40 +0000
Message-ID: <254772.rc1324499790@nixpkgs.nixlore.dev>
In-Reply-To: <254772.patch.51e20bb809fb@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev> <254772.patch.51e20bb809fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#discussion_r1324499790
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix b/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix
> @@ -0,0 +1,385 @@
> [...]
> +        in
> +        warnings ++ requiresUnpackagedWarnings;
> +    in
> +    rec {
> +      inherit name requires requiresUnpackaged optional;
> +      warnings = warningsList;
> +      hasWarnings = warnings != [ ];
> +      warningsToString = lib.strings.concatStringsSep " " warnings;

Adding these two attributes, which are derived from `warnings` in a simple way, seems strange to me. I'd rather create variables for them wherever you actually *use* them. It turns out the usage actually is in `default.nix`, so you split up the logic for processing warnings into two files. I'd suggest in `plugins.nix` you just define `warnings`, and all further computation should be done in the block for `propagatedBuildInputs` in `default.nix`, using variables as you like.
