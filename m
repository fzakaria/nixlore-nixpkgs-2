From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentry-native: init at 0.4.11
Date: Fri, 23 Jul 2021 15:46:53 +0000
Message-ID: <130776.rc675664692@nixpkgs.nixlore.dev>
In-Reply-To: <130776.rc674876031@nixpkgs.nixlore.dev>
References: <130776@nixpkgs.nixlore.dev> <130776.rc674876031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130776#discussion_r675664692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sentry-native/default.nix b/pkgs/development/libraries/sentry-native/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.4.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "getsentry";
> +    repo = "sentry-native";
> +    rev = "${version}";
> +    sha256 = "sha256-RmCFpqm82lTh1AHxfTQRsnxTGOw3JowECiLo3pc0/rE=";
> +    fetchSubmodules = true;

We do not want to use the vendored libs. We want to the ones from the package manager to only have one version get updates and security fixes and have nixos specific patches.

Try not fetching the submodules and add the packages to buildInputs if the build script picks them up. If not you can symlink them to the expected locations. If some packages are not in nixpkgs they should be packaged.

> Do you mean to get the src files from somewhere else?

Either from nixpkgs or if it is a repo with data or something else they can be either fetched or be used from the submodules but we should never use libraries from there if we have no reason to do so.

> If so could you point me to an example?

https://github.com/NixOS/nixpkgs/blob/474736d1c87fb5355b63f0fefff4443defee7160/pkgs/applications/editors/aseprite/skia.nix#L38

but they shouldn't be linked in preConfigure, instead use postUnpack or postPatch.
