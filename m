From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 28 Mar 2022 15:13:57 +0000
Message-ID: <165484.rc836545416@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc836360431@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc836360431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r836545416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrevolve/default.nix b/pkgs/development/python-modules/pyrevolve/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "2.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "b49aea5cd6c520ac5fcd1d25fa23fe2c5502741d2965f3eee10be067e7b0efb4";
> +  };
> +
> +  buildInputs = [ versioneer cython numpy ];

nativeBuildInputs is everything that is run on the build machine. buildInputs is everything that is linked against and used on the final machine. This is required for cross compiling.
