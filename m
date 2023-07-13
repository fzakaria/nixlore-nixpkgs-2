From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mdx: Reduce closure size
Date: Thu, 13 Jul 2023 15:09:33 +0000
Message-ID: <241476.rc1262705437@nixpkgs.nixlore.dev>
In-Reply-To: <241476.patch.1ed74f3536d2@nixpkgs.nixlore.dev>
References: <241476@nixpkgs.nixlore.dev> <241476.patch.1ed74f3536d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241476#discussion_r1262705437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mdx/default.nix b/pkgs/development/ocaml-modules/mdx/default.nix
> @@ -17,7 +17,10 @@ buildDunePackage rec {
>    };
>  
>    nativeBuildInputs = [ cppo ];
> -  propagatedBuildInputs = [ astring fmt logs csexp ocaml-version odoc-parser re findlib ];
> +  propagatedBuildInputs = [
> +    (logs.override { jsooSupport = false; lwtSupport = false; })

This should be done in a let in and be named logs' to avoid using two variants of logs by accident and making this list rather big
