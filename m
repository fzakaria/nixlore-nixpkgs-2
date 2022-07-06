From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Wed, 06 Jul 2022 04:11:35 +0000
Message-ID: <180299.rc914396953@nixpkgs.nixlore.dev>
In-Reply-To: <180299.rc914382935@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.rc914382935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r914396953
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "0.1.1";
> +in
> +stdenv.mkDerivation {
> +  pname = "bun";
> +  version = version;
> +  src = fetchurl {
> +    url = "https://github.com/Jarred-Sumner/bun-releases-for-updater/releases/download/bun-v${version}/bun-linux-x64.zip";
> +    sha256 = "sha256-UcBNcWJ7+ZhoUn9qADl6uovAE6kOHvGgIICk6T0pHA0=";

I found the zig is currently marked as broken on darwin (#86299), so may not be able to patched in nix without upstream fix.

And bun uses patched `webkit` on linux during the build by zig, and produces cross-platform outputs. I'm not sure the `webkit` can be built on darwin with nix.

I'm just one of the nixpkgs contributors, but I'd probably use tarballs and zip files from bun github releases. (since the build is quite difficult and looks hacky) In this case there should be different url & sha256 per platform, and exact `meta.platforms` value is required.
