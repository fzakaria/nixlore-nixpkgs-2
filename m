From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvm: init at 0.7.0
Date: Mon, 26 Oct 2020 07:29:59 +0000
Message-ID: <101728.rc511760159@nixpkgs.nixlore.dev>
In-Reply-To: <101728.rc511737188@nixpkgs.nixlore.dev>
References: <101728@nixpkgs.nixlore.dev> <101728.rc511737188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101728#discussion_r511760159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tvm/default.nix b/pkgs/development/compilers/tvm/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  # directory which errneously gets mangled by the eager `fixCmakeFiles`
> +  # function in Nix's CMake setup-hook.sh to ./src/target/var/empty/,
> +  # which then breaks the build. Toggling this flag instructs Nix to
> +  # not mangle the legitimate use of the opt/ folder.
> +  dontFixCmake = true;
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {

Unrelated to this PR: I have set this nowhere for my packages and they are all build on hydra for darwin and NixOS if I did not misinterpret that. To be honest I don't understand that flag fully.
