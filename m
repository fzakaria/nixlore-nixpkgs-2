From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Thu, 04 Mar 2021 22:48:13 +0000
Message-ID: <98734.rc587883395@nixpkgs.nixlore.dev>
In-Reply-To: <98734.rc578935614@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.rc578935614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r587883395
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/zerobin/default.nix b/pkgs/applications/networking/zerobin/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, pythonOlder
> +, buildPythonApplication
> +, fetchFromGitHub
> +, nodePackages
> +, doit
> +}:
> +
> +buildPythonApplication rec {

Oops, sorry I should have tested the build before uploading. Because the replacing of `python3Packages.callPackage` by `callPackage` in last change, `pythonOlder` needed to be imported from `python3Packages`.
Note that instead of `python3.pkgs` I'm using the `python3Packages` alias, just because it's what is suggested in https://nixos.org/manual/nixpkgs/stable/#python-library-packages-in-nixpkgs
