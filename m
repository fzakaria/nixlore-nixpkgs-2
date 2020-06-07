From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Sun, 07 Jun 2020 12:08:57 +0000
Message-ID: <89689.rc436356450@nixpkgs.nixlore.dev>
In-Reply-To: <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev> <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#discussion_r436356450
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minipro/default.nix b/pkgs/development/tools/minipro/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchGit {
> +    url = "https://gitlab.com/DavidGriffith/minipro.git";
> +    rev = "896fe7d9d6f1e77931626d273e880856884ee6d8";
> +  };
> +
> +  PKG_CONFIG = "${pkg-config}/bin/pkg-config";
> +
> +  nativeBuildInputs = with pkgs; [

You shouldn't use `with pkgs;` here, import them at the top instead. You should drop the `pkgs` attribute all together.
