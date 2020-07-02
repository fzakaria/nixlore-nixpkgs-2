From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Thu, 02 Jul 2020 15:35:43 +0000
Message-ID: <90430.rc449093845@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r449093845
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
> @@ -11,8 +14,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  buildInputs = [ python3 perl ];
> -  propagatedBuildInputs = [ textual-window-manager ];
> +  buildInputs = [ makeWrapper python3 perl newt ];
> +  propagatedBuildInputs = [ textual-window-manager screen ];
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/byobu-config" --prefix PYTHONPATH : ${newtPythonLib}

We try to avoid prefixing to PYTHONPATH.
