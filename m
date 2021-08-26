From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.vlq: init at 0.2.1
Date: Thu, 26 Aug 2021 09:15:21 +0000
Message-ID: <135687.rc696447446@nixpkgs.nixlore.dev>
In-Reply-To: <135687.rc696378715@nixpkgs.nixlore.dev>
References: <135687@nixpkgs.nixlore.dev> <135687.rc696378715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135687#discussion_r696447446
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/vlq/default.nix b/pkgs/development/ocaml-modules/vlq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, dune-configurator
> +}:
> +
> +buildDunePackage rec {
> +  pname = "vlq";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {

Here the issue is not really about how you download but _what_ you download. Indeed, the tarball made by the authors and branded as “this is the source code of my release” should be preferred. In this particular case, it does not match the contents of the git repository; in particular, the `dune-project` file has a line `(version v0.2.1)` that is absent in the repository (and arguably useful in a packaged library).
