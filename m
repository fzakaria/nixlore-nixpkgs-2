From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Fri, 14 Aug 2020 23:58:20 +0000
Message-ID: <95450.rc470909425@nixpkgs.nixlore.dev>
In-Reply-To: <95450.patch.5ef9d22ef19c@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev> <95450.patch.5ef9d22ef19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#discussion_r470909425
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/9.x.nix b/pkgs/development/libraries/vtk/9.x.nix
> @@ -0,0 +1,75 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Open source libraries for 3D computer graphics, image processing and visualization";
> +    homepage = "https://www.vtk.org/";
> +    license = stdenv.lib.licenses.bsd3;
> +    maintainers = with stdenv.lib.maintainers; [ knedlsepp ];
> +    platforms = with stdenv.lib.platforms; unix;

personal preference
```suggestion
  meta = with stdenv.lib; {
    description = "Open source libraries for 3D computer graphics, image processing and visualization";
    homepage = "https://www.vtk.org/";
    license = licenses.bsd3;
    maintainers = with maintainers; [ knedlsepp ];
    platforms = with platforms; unix;
```
