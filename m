From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.glfw: init at 2.2.0
Date: Fri, 10 Sep 2021 15:04:04 +0000
Message-ID: <137256.rc706256677@nixpkgs.nixlore.dev>
In-Reply-To: <137256.rc706045344@nixpkgs.nixlore.dev>
References: <137256@nixpkgs.nixlore.dev> <137256.rc706045344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137256#discussion_r706256677
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glfw/default.nix b/pkgs/development/python-modules/glfw/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  patches = [ ./search-path.patch ];
> +  postPatch = ''
> +    substituteInPlace glfw/library.py --replace "@GLFW@" '${glfw3}/lib'
> +  '';
> +  propagatedBuildInputs = [ glfw3 ];
> +
> +  doCheck = false;

Thanks, I applied it.
