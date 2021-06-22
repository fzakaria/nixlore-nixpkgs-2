From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add JSON package to gitolite environment.
Date: Tue, 22 Jun 2021 10:31:53 +0000
Message-ID: <127683.rc656091051@nixpkgs.nixlore.dev>
In-Reply-To: <127683.patch.a22d1d02a20b@nixpkgs.nixlore.dev>
References: <127683@nixpkgs.nixlore.dev> <127683.patch.a22d1d02a20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127683#discussion_r656091051
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitolite/default.nix b/pkgs/applications/version-management/gitolite/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>  
>    postFixup = ''
>      wrapProgram $out/bin/gitolite-shell \
> -      --prefix PATH : ${lib.makeBinPath [ git perl ]}
> +      --prefix PATH : ${lib.makeBinPath [ git perl.withPackages (p: [ p.JSON ])]}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ git (perl.withPackages (p: [ p.JSON ])) ]}
```
