From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Wed, 27 Apr 2022 15:47:27 +0000
Message-ID: <165484.rc859961601@nixpkgs.nixlore.dev>
In-Reply-To: <165484.patch.8fe808d10a12@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.patch.8fe808d10a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r859961601
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +        -e "s/<.*//g" \
> +        -i requirements.txt
> +  '';
> +
> +  checkInputs = [ pytestCheckHook pytest-xdist matplotlib ];
> +
> +  # I've had to disable the following tests since they fail while using nix-build, but they do pass
> +  # outside the build. They mostly related to the usage of MPI in a sandboxed environment.

Added parallel testing because it was freaking slow @SuperSandro2000 .
