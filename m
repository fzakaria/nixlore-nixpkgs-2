From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Verible: compile on Linux and Darwin.
Date: Sun, 05 Feb 2023 23:10:24 +0000
Message-ID: <214797.rc1096826120@nixpkgs.nixlore.dev>
In-Reply-To: <214797.rc1096815084@nixpkgs.nixlore.dev>
References: <214797@nixpkgs.nixlore.dev> <214797.rc1096815084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214797#discussion_r1096826120
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/verible/default.nix b/pkgs/development/tools/language-servers/verible/default.nix
> @@ -49,7 +49,9 @@ buildBazelPackage rec {
>      # of the output derivation ? Is there a more robust way to do this ?
>      # (Hashes extracted from the ofborg build logs)
>      sha256 = {
> +      aarch64-darwin = "sha256-dYJoae3+u+gpULHS8nteFzzL974cVJ+cJzeG/Dz2HaQ=";
>        aarch64-linux = "sha256-dYJoae3+u+gpULHS8nteFzzL974cVJ+cJzeG/Dz2HaQ=";
> +      x86_64-darwin = "sha256-Jd99+nhqgZ2Gwd78eyXfnSSfbl8C3hoWkiUnzJG1jqM=";
>        x86_64-linux = "sha256-Jd99+nhqgZ2Gwd78eyXfnSSfbl8C3hoWkiUnzJG1jqM=";

Something like:
```
if stdenv.isx86_64 then ...
else if stdenv.isAarch64 then ...
else throw "Unsupported architecture";
```
