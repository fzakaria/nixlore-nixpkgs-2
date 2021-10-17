From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Sun, 17 Oct 2021 10:01:12 +0000
Message-ID: <141866.rc730388133@nixpkgs.nixlore.dev>
In-Reply-To: <141866.rc730292473@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev> <141866.rc730292473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#discussion_r730388133
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywayland/default.nix b/pkgs/development/python-modules/pywayland/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildInputs = [ wayland ];
> +  propagatedBuildInputs = [ cffi ];
> +
> +  postBuild = ''
> +    python pywayland/ffi_build.py
> +  '';
> +
> +  doCheck = false;

Right, I was going to look into that, and then I forgot about it. Fixed them by defining an `XDG_RUNTIME_DIR`.
