From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 1.5 -> 2.3.0
Date: Wed, 05 Jul 2023 12:18:59 +0000
Message-ID: <205220.rc1253023277@nixpkgs.nixlore.dev>
In-Reply-To: <205220.patch.b5324488242b@nixpkgs.nixlore.dev>
References: <205220@nixpkgs.nixlore.dev> <205220.patch.b5324488242b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205220#discussion_r1253023277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/stgit/default.nix b/pkgs/applications/version-management/stgit/default.nix
> @@ -40,25 +56,28 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  buildFlags = [ "all" "doc" ];
> +  buildPhase = ''
> +    make all ${makeFlags}
> +  '';
> +
> +  checkPhase = ''
> +    make test ${makeFlags}
> +  '';

We don't need to manually define this, it should just work with makeFlags. Also runHook is missing
