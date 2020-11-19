From: "iko-soy" <iko-soy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runLaTeX: fixed empty table of contents + refactor
Date: Thu, 19 Nov 2020 09:38:27 +0000
Message-ID: <104185.rc526719362@nixpkgs.nixlore.dev>
In-Reply-To: <104185.rc526464253@nixpkgs.nixlore.dev>
References: <104185@nixpkgs.nixlore.dev> <104185.rc526464253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104185#discussion_r526719362
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/nix/run-latex.sh b/pkgs/tools/typesetting/tex/nix/run-latex.sh
> @@ -61,10 +66,7 @@ if test -n "$copySources"; then
> [...]
>  
>  
> -echo "PASS 1..."
>  runLaTeX
> -echo
> -
>  
>  for auxFile in $(find . -name "*.aux"); do

Are you suggesting we check if the `.aux` file contains writes to the `toc` table and only have the additional pass if there are writes?
This could work, but I suspect that the issue might arise with more than just the `toc` table, and having somewhat complex logic to parse `.aux` files and determine if certain tables need additional passes seems error-prone and not worth the optimization.

Furthermore, such an optimization would only be useful when the document both: doesn't have a table of contents, and does not write anything to the table of contents (does not use `\section` and friends) which seems like an **extremely** small use case.
