From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Tue, 11 Apr 2023 14:17:10 +0000
Message-ID: <223056.rc1162889324@nixpkgs.nixlore.dev>
In-Reply-To: <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1162889324
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -313,6 +313,78 @@ self: super: {
> [...]
> +      substituteInPlace coq/consts.py \
> +        --replace "VARS = TOP_LEVEL / \".vars\"" "VARS = Path.home() / \".cache/coq_nvim/vars\"";
> +      substituteInPlace coq/__main__.py \
> +        --replace "_IN_VENV = _RT_PY == _EXEC_PATH" "_IN_VENV = True"
> +      substituteInPlace coq/__main__.py \
> +        --replace "elif lock != _REQ:" "elif False:"
> +    '';
> +  });

Would prefer this to be a proper patch instead of using `substituteInPlace`. This is the kinda of thing that if upstream changes we need to fix the patch (`substituteInPlace` will fail silently).
