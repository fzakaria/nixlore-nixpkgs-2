From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: fix linux binary with patchelf
Date: Mon, 20 Mar 2023 10:44:46 +0000
Message-ID: <222139.rc1141930468@nixpkgs.nixlore.dev>
In-Reply-To: <222139.patch.72f784dbbe55@nixpkgs.nixlore.dev>
References: <222139@nixpkgs.nixlore.dev> <222139.patch.72f784dbbe55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222139#discussion_r1141930468
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -21,27 +21,63 @@ let
> [...]
>    src = fetchzip {
>      url = "https://github.com/balena-io/balena-cli/releases/download/v${version}/balena-cli-v${version}-${plat}-standalone.zip";
>      inherit sha256;
>    };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "balena-cli";
> +  inherit version src;

:+1:
