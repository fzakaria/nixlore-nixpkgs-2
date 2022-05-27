From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Fri, 27 May 2022 18:10:50 +0000
Message-ID: <173782.rc883875766@nixpkgs.nixlore.dev>
In-Reply-To: <173782.rc880279955@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev> <173782.rc880279955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#discussion_r883875766
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  doCheck = false;
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    python3.pkgs.wrapPython
> +  ];
> +  propagatedBuildInputs = [

Well, then `gobject-introspection` itself is not actually needed, only the setup hook for setting `XDG_DATA_DIRS`.
