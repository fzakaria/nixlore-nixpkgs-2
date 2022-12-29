From: "hv15" <hv15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sac2c: init at v1.3.3-MijasCosta-1026-g3af2
Date: Thu, 29 Dec 2022 13:56:53 +0000
Message-ID: <207183.rc1058967732@nixpkgs.nixlore.dev>
In-Reply-To: <207183@nixpkgs.nixlore.dev>
References: <207183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207183#discussion_r1058967732
X-GitHub-Login: hv15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sac2c/sac2c-stdlib.nix b/pkgs/development/compilers/sac2c/sac2c-stdlib.nix
> @@ -0,0 +1,82 @@
> [...]
> +    substituteInPlace cmake-common/generate-version-vars.cmake \
> +      --replace "\''${GIT_EXECUTABLE} describe --tags --abbrev=4 --dirty" "echo ${version}"
> +
> +    substituteInPlace cmake-common/misc-macros.cmake \
> +      --replace "-DUSER_HOME=\"\''$ENV{HOME}\"" "-DUSER_HOME=$TMPDIR"
> +
> +    substituteInPlace src/CMakeLists.txt \
> +      --replace "MESSAGE (DEBUG" " MESSAGE (STATUS" \

is nix senstive to the output?
