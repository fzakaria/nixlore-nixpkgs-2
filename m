From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Thu, 15 Jul 2021 15:04:25 +0000
Message-ID: <116690.rc670548803@nixpkgs.nixlore.dev>
In-Reply-To: <116690.patch.8487cdff99ed@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev> <116690.patch.8487cdff99ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#discussion_r670548803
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

This is unrelated to this PR, but this is actually incorrect in case of a monorepo. Anyway, `useDune2` is also broken for other reasons (it doesn't override the configure and build phases).
