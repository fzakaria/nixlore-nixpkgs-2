From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Mon, 06 Sep 2021 14:49:44 +0000
Message-ID: <116690.rc702953707@nixpkgs.nixlore.dev>
In-Reply-To: <116690.rc670548803@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev> <116690.rc670548803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#discussion_r702953707
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
> @@ -4,106 +4,112 @@ with builtins; with lib;
> [...]
> +      optional (match ".*doc$" (args.installTargets or "") != null)
> +        "DOCDIR=$(out)/share/coq/${coq.coq-version}/" ++
> +      extraInstallFlags;
> +  })
> +  // (optionalAttrs useDune2 {
> +    installPhase = ''
> +      runHook preInstall
> +      dune install --prefix=$out

This was fixed in another PR.
