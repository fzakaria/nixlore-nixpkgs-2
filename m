From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepwave: init at 0.0.11
Date: Mon, 20 Jun 2022 17:23:35 +0000
Message-ID: <178145.rc901879357@nixpkgs.nixlore.dev>
In-Reply-To: <178145.rc901870631@nixpkgs.nixlore.dev>
References: <178145@nixpkgs.nixlore.dev> <178145.rc901870631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178145#discussion_r901879357
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepwave/default.nix b/pkgs/development/python-modules/deepwave/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  preBuild = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  propagatedBuildInputs = [ pytorch ];
> +
> +  checkInputs = [
> +    ninja

it only uses the ninja at runtime, so it will not be used in the buildPhase, hence no need to put it in the nativeBuildInputs. The reason I did the postPatch thing is because the setup.cfg most likely asks for the pip version of ninja, which we don't have. In the first time you import the library it compiles everything with ninja and caches the binaries.
