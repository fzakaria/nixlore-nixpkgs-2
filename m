From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_19: init at 19.0.7
Date: Wed, 06 Jul 2022 19:48:02 +0000
Message-ID: <180269.rc915199316@nixpkgs.nixlore.dev>
In-Reply-To: <180269.patch.715b7691f2c4@nixpkgs.nixlore.dev>
References: <180269@nixpkgs.nixlore.dev> <180269.patch.715b7691f2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180269#discussion_r915199316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/generic.nix b/pkgs/development/tools/electron/generic.nix
> @@ -39,17 +40,18 @@ let
> [...]
>    tags = {
> -    i686-linux = "linux-ia32";
>      x86_64-linux = "linux-x64";
>      armv7l-linux = "linux-armv7l";
>      aarch64-linux = "linux-arm64";
>      x86_64-darwin = "darwin-x64";
>      aarch64-darwin = "darwin-arm64";
> +  } // lib.optionalAttrs (lib.versionOlder version "19.0.0") {

I think this is breaking eval because the attr is missing on 19.0.0 and get is returning unsupported platform which is not a valid hash. I think in line 58 a throw is missing to make this return valid syntax again.
