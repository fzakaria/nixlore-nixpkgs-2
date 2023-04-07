From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Fri, 07 Apr 2023 19:40:30 +0000
Message-ID: <223056.rc1160922208@nixpkgs.nixlore.dev>
In-Reply-To: <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1160922208
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -313,6 +313,78 @@ self: super: {
> [...]
> +      (let
> +        version = extractDepVersion "std2";
> +      in buildPythonPackage {
> +        pname = "std2";
> +        inherit version;
> +        format = "pyproject";
> +        propagatedBuildInputs = [ setuptools ];
> +        src = fetchFromGitHub ({

Unnecessary `({`

Just `{` is enough
