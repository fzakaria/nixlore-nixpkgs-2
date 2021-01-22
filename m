From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: enable tests
Date: Fri, 22 Jan 2021 14:17:18 +0000
Message-ID: <110485.rc562660101@nixpkgs.nixlore.dev>
In-Reply-To: <110485.patch.89d3e3c01243@nixpkgs.nixlore.dev>
References: <110485@nixpkgs.nixlore.dev> <110485.patch.89d3e3c01243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110485#discussion_r562660101
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gh/default.nix b/pkgs/applications/version-management/git-and-tools/gh/default.nix
> @@ -30,8 +35,10 @@ buildGoModule rec {
> [...]
>    '';
>  
> -  # fails with `unable to find git executable in PATH`
> -  doCheck = false;
> +  checkInputs = [ git ];
> +  checkPhase = ''
> +    make test
> +  '';

Requires a custom ``checkPhase`` b/c it uses a custom ``buildPhase/installPhase``, so some of the shell functions (i.e. ``getGoDirs()``) that the ``buildGoModule.checkPhase`` expects are missing.
