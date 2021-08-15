From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acl2: 8.3 -> 8.4, sbcl: backport ARM segfault fix
Date: Sun, 15 Aug 2021 00:32:22 +0000
Message-ID: <134081.rc689008964@nixpkgs.nixlore.dev>
In-Reply-To: <134081.patch.3b3251376742@nixpkgs.nixlore.dev>
References: <134081@nixpkgs.nixlore.dev> <134081.patch.3b3251376742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134081#discussion_r689008964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/acl2/default.nix b/pkgs/development/interpreters/acl2/default.nix
> @@ -84,14 +80,17 @@ in stdenv.mkDerivation rec {
>      ln -s $out/share/${pname}/books/build/clean.pl $out/bin/${pname}-clean
>    '';
>  
> -  preDistPhases = [ (if certifyBooks then "certifyBooksPhase" else "removeBooksPhase") ];
> +  preDistPhases = [(if certifyBooks then "certifyBooksPhase" else "removeBooksPhase")];

```suggestion
  preDistPhases = [ (if certifyBooks then "certifyBooksPhase" else "removeBooksPhase") ];
```
