From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix treeo, treex, elegy
Date: Wed, 30 Mar 2022 02:51:19 +0000
Message-ID: <166167.rc838070341@nixpkgs.nixlore.dev>
In-Reply-To: <166167.rc838002365@nixpkgs.nixlore.dev>
References: <166167@nixpkgs.nixlore.dev> <166167.rc838002365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166167#discussion_r838070341
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treeo/default.nix b/pkgs/development/python-modules/treeo/default.nix
> @@ -8,20 +9,26 @@
> [...]
> -  postPatch = ''
> -    substituteInPlace pyproject.toml \
> -      --replace 'typing-extensions = "^3.10.0"' 'typing-extensions = "*"'
> -  '';
> +  # See https://github.com/cgarciae/treex/issues/68.
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/cgarciae/treeo/pull/14.patch";

Done in https://github.com/NixOS/nixpkgs/pull/166167/commits/db60f460b67463cdc12c3ad2982a49a80269717e
