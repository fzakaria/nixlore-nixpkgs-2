From: "nirs" <nirs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blkhash: init at 0.7.1
Date: Sat, 11 Feb 2023 18:45:33 +0000
Message-ID: <215551.rc1103679060@nixpkgs.nixlore.dev>
In-Reply-To: <215551.patch.7944544336d7@nixpkgs.nixlore.dev>
References: <215551@nixpkgs.nixlore.dev> <215551.patch.7944544336d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215551#discussion_r1103679060
X-GitHub-Login: nirs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blkhash/default.nix b/pkgs/development/libraries/blkhash/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    cd "$sourceRoot/subprojects"
> +    cp -R --no-preserve=mode,ownership ${unity} unity
> +  )'';
> +
> +  dontUseCmakeConfigure = true;
> +
> +  buildInputs = [
> +    makeWrapper

The manual recommends to add makeWrapper in nativeBuildInputs.
https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper

Since the wrapper is created on the build machine we want the native version.
