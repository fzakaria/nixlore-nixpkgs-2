From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shutter: 0.94.3 -> 0.97
Date: Tue, 03 Aug 2021 20:51:35 +0000
Message-ID: <132565.rc682093504@nixpkgs.nixlore.dev>
In-Reply-To: <132565.patch.ac72256745ee@nixpkgs.nixlore.dev>
References: <132565@nixpkgs.nixlore.dev> <132565.patch.ac72256745ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132565#discussion_r682093504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/shutter/default.nix b/pkgs/applications/graphics/shutter/default.nix
> @@ -1,39 +1,104 @@
> [...]
> +  postPatch = ''
> +    patchShebangs .
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --set PERL5LIB ${perlPackages.makePerlPath perlModules} \
> +      --prefix PATH : ${imagemagick.out}/bin \

```suggestion
      --prefix PATH : ${lib.makeBinPath [ imagemagick.out]} \
```
