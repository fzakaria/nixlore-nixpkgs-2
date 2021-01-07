From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 07 Jan 2021 20:32:34 +0000
Message-ID: <105877.rc553572280@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r553572280
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
> @@ -1,40 +1,78 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "math-comp";
> -    repo = "multinomials";
> -    rev = version;
> -    sha256 = "1qmbxp1h81cy3imh627pznmng0kvv37k4hrwi2faa101s6bcx55m";
> -  };
> +{ coq, mkCoqDerivation, mathcomp, mathcomp-finmap, mathcomp-bigenough,
> +  lib, fetchFromGitHub, version ? null }:

Why is there a `fetchFromGitHub` argument? It's not used, right?
