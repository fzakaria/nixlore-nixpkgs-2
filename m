From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boilr: init at 1.9.4
Date: Wed, 09 Aug 2023 13:46:00 +0000
Message-ID: <247991.rc1288510132@nixpkgs.nixlore.dev>
In-Reply-To: <247991@nixpkgs.nixlore.dev>
References: <247991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247991#discussion_r1288510132
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/boilr/default.nix b/pkgs/games/boilr/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  postInstall = ''
> +    patchelf --add-rpath "${lib.makeLibraryPath rpathLibs}" $out/bin/boilr
> +  '';
> +
> +  dontPatchELF = true;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
