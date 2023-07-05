From: "skyfmmf" <skyfmmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 1.5 -> 2.3.0
Date: Wed, 05 Jul 2023 22:02:52 +0000
Message-ID: <205220.rc1253699402@nixpkgs.nixlore.dev>
In-Reply-To: <205220.rc1253023277@nixpkgs.nixlore.dev>
References: <205220@nixpkgs.nixlore.dev> <205220.rc1253023277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205220#discussion_r1253699402
X-GitHub-Login: skyfmmf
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

I just tried, it doesn't. But it turns out, most of the flags are not necessary anymore, I'll clean them up and add the runHooks with the next release of stgit
