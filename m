From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvm: init at 0.7.0
Date: Mon, 26 Oct 2020 06:16:44 +0000
Message-ID: <101728.rc511737570@nixpkgs.nixlore.dev>
In-Reply-To: <101728.patch.2eafe0ca1c30@nixpkgs.nixlore.dev>
References: <101728@nixpkgs.nixlore.dev> <101728.patch.2eafe0ca1c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101728#discussion_r511737570
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tvm/default.nix b/pkgs/development/compilers/tvm/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = [ cmake git ];
> +  # TVM CMake build uses some sources in the project's ./src/target/opt/
> +  # directory which errneously gets mangled by the eager `fixCmakeFiles`
> +  # function in Nix's CMake setup-hook.sh to ./src/target/var/empty/,
> +  # which then breaks the build. Toggling this flag instructs Nix to
> +  # not mangle the legitimate use of the opt/ folder.
> +  dontFixCmake = true;
> +  enableParallelBuilding = true;

AFAIR parallel building is implied when using cmake
