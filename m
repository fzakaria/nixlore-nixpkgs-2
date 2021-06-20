From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive.combine: improve creation of language files
Date: Sun, 20 Jun 2021 00:42:44 +0000
Message-ID: <127489.rc654857715@nixpkgs.nixlore.dev>
In-Reply-To: <127489.rc654839971@nixpkgs.nixlore.dev>
References: <127489@nixpkgs.nixlore.dev> <127489.rc654839971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127489#discussion_r654857715
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/UPGRADING.md b/pkgs/tools/typesetting/tex/texlive/UPGRADING.md
> @@ -36,7 +36,7 @@ See https://tug.org/texlive/acquire-mirror.html for instructions.
>  
>  ```bash
>  curl -L http://mirror.ctan.org/tex-archive/systems/texlive/tlnet/tlpkg/texlive.tlpdb.xz \
> -         | xzcat | uniq -u | sed -rn -f ./tl2nix.sed > ./pkgs.nix
> +         | xzcat | uniq | sed -rn -f ./tl2nix.sed | uniq > ./pkgs.nix

Oh, I had to pick up some another URL quickly because for `curl -L http://mirror.ctan.org/tex-archive/systems/texlive/tlnet/tlpkg/texlive.tlpdb.xz` I would get
```
<!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML 2.0//EN">
<html><head>
<title>404 Not Found</title>
</head><body>
<h1>Not Found</h1>
<p>The requested URL /ctan/tex-archive/tex-archive/systems/texlive/tlnet/tlpkg/texlive.tlpdb.xz was not found on this server.</p>
</body></html>
```
Do you get the same?
