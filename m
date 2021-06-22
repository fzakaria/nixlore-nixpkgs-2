From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add JSON package to gitolite environment.
Date: Tue, 22 Jun 2021 00:10:38 +0000
Message-ID: <127683.rc655786100@nixpkgs.nixlore.dev>
In-Reply-To: <127683.patch.a22d1d02a20b@nixpkgs.nixlore.dev>
References: <127683@nixpkgs.nixlore.dev> <127683.patch.a22d1d02a20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127683#discussion_r655786100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitolite/default.nix b/pkgs/applications/version-management/gitolite/default.nix
> @@ -29,7 +29,8 @@ stdenv.mkDerivation rec {
>  
>    postFixup = ''
>      wrapProgram $out/bin/gitolite-shell \
> -      --prefix PATH : ${lib.makeBinPath [ git perl ]}
> +      --prefix PATH : ${lib.makeBinPath [ git perl ]} \
> +      --prefix PERL5LIB : "${with perlPackages; makePerlPath [ JSON ]}"

```suggestion
      --prefix PATH : ${lib.makeBinPath [ git perl.withPackages (p: [ p.JSON ])]}
```
