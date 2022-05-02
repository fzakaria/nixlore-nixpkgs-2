From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages.metacoq: create package
Date: Mon, 02 May 2022 10:23:22 +0000
Message-ID: <162639.rc862739027@nixpkgs.nixlore.dev>
In-Reply-To: <162639.patch.48e6658b94a8@nixpkgs.nixlore.dev>
References: <162639@nixpkgs.nixlore.dev> <162639.patch.48e6658b94a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162639#discussion_r862739027
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/metacoq/default.nix b/pkgs/development/coq-modules/metacoq/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +let
> +  repo  = "metacoq";
> +  owner = "MetaCoq";
> +  defaultVersion = with versions; switch coq.coq-version [
> +      { case = "8.11"; out = "1.0-beta2-8.11"; }
> +      { case = "8.12"; out = "1.0-beta2-8.12"; }
> +      # Do not provide 8.13 because it does not compile with equations 1.3 provided by default (only 1.2.3)
> +      # { case = "8.13"; out = "1.0-beta2-8.13"; }

Your switch could test not just the Coq version but also the Equations version so that MetaCoq is made available as soon as Equations is set at the right version. You could inspire of packages testing both Coq and MathComp version.
