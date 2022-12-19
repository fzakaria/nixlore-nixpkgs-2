From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glob-cpp: init at 0.0.1
Date: Mon, 19 Dec 2022 01:30:42 +0000
Message-ID: <206482.rc1051719006@nixpkgs.nixlore.dev>
In-Reply-To: <206482.patch.66c485bf1603@nixpkgs.nixlore.dev>
References: <206482@nixpkgs.nixlore.dev> <206482.patch.66c485bf1603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206482#discussion_r1051719006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glob-cpp/default.nix b/pkgs/development/libraries/glob-cpp/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  preConfigure = ''
> +    mkdir -p ${placeholder "out"}/share/cpm
> +    cp ${cpm-cmake}/share/cpm/CPM.cmake ${placeholder "out"}/share/cpm/CPM_0.27.2.cmake
> +  '';
> +
> +  cmakeFlags = [
> +    "-DCPM_SOURCE_CACHE=${placeholder "out"}/share"

```suggestion
    mkdir -p $out/share/cpm
    cp ${cpm-cmake}/share/cpm/CPM.cmake $out/share/cpm/CPM_0.27.2.cmake
  '';

  cmakeFlags = [
    "-DCPM_SOURCE_CACHE=$out/share"
```
can we avoid hardcoding the version number?
