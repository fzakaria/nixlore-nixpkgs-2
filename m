From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Wed, 24 Mar 2021 13:05:31 +0000
Message-ID: <117447.rc600457631@nixpkgs.nixlore.dev>
In-Reply-To: <117447.rc600454505@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev> <117447.rc600454505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#discussion_r600457631
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +  kklib = stdenv.mkDerivation {
> +    pname = "kklib";
> +    inherit version;
> +    src = "${src}/kklib";
> +    nativeBuildInputs = [ cmake ];
> +  };
> +  runtimeDeps = [ cmake gcc ];

Yeah, works here since on macOS it uses clangStdenv.
