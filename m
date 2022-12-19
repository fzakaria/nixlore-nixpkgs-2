From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glob-cpp: init at 0.0.1
Date: Mon, 19 Dec 2022 01:35:32 +0000
Message-ID: <206482.rc1051722489@nixpkgs.nixlore.dev>
In-Reply-To: <206482.rc1051719006@nixpkgs.nixlore.dev>
References: <206482@nixpkgs.nixlore.dev> <206482.rc1051719006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206482#discussion_r1051722489
X-GitHub-Login: ken-matsui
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

Unfortunately, we cannot. The version is hardcoded in the [source repository](https://github.com/p-ranav/glob/blob/v0.0.1/cmake/CPM.cmake).
