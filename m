From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix treeo, treex, elegy
Date: Wed, 30 Mar 2022 00:03:46 +0000
Message-ID: <166167.rc838002365@nixpkgs.nixlore.dev>
In-Reply-To: <166167.patch.db60f460b674@nixpkgs.nixlore.dev>
References: <166167@nixpkgs.nixlore.dev> <166167.patch.db60f460b674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166167#discussion_r838002365
X-GitHub-Login: SuperSandro2000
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

Please fetch the commits individually to prevent errors when the PR is updated.
