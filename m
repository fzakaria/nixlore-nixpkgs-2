From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Wed, 20 Oct 2021 11:16:12 +0000
Message-ID: <141866.rc732668995@nixpkgs.nixlore.dev>
In-Reply-To: <141866.patch.c00092afde5f@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev> <141866.patch.c00092afde5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#discussion_r732668995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywayland/default.nix b/pkgs/development/python-modules/pywayland/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [ cffi ];
> +
> +  postBuild = ''
> +    ${python.interpreter} pywayland/ffi_build.py
> +  '';
> +
> +  # Tests need this to create sockets
> +  XDG_RUNTIME_DIR = "/build";

We can't do this as the path is configurable.
