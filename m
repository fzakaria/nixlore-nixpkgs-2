From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-one-mono: init at 1.2.0
Date: Thu, 18 May 2023 16:33:02 +0000
Message-ID: <232467.rc1198035906@nixpkgs.nixlore.dev>
In-Reply-To: <232467.patch.89a924d1659e@nixpkgs.nixlore.dev>
References: <232467@nixpkgs.nixlore.dev> <232467.patch.89a924d1659e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232467#discussion_r1198035906
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenvNoCC, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "intel-one-mono";
> +  version = "1.2.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/ttf.zip";

There's also an opentype font that should be installed. See #231784 for reference.
With the new 1.2.0 release I guess this could also use `fetchFromGitHub` since the tagged release now has `otf` & `ttf` folders.
