From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mdx: Reduce closure size
Date: Tue, 18 Jul 2023 12:40:30 +0000
Message-ID: <241476.rc1266710979@nixpkgs.nixlore.dev>
In-Reply-To: <241476.rc1262705437@nixpkgs.nixlore.dev>
References: <241476@nixpkgs.nixlore.dev> <241476.rc1262705437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241476#discussion_r1266710979
X-GitHub-Login: Julow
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

Changed. I also found that I got the enable flags wrong, fixed too.
