From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.ansible-lint: 5.0.2 -> 5.0.8
Date: Wed, 12 May 2021 16:44:10 +0000
Message-ID: <122442.rc631218701@nixpkgs.nixlore.dev>
In-Reply-To: <122442.rc630692845@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev> <122442.rc630692845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442#discussion_r631218701
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
> @@ -31,9 +29,35 @@ buildPythonPackage rec {
> [...]
> -  checkInputs = [ pytestCheckHook pytest-xdist git ];
> +  postPatch = ''
> +    # fixes test_get_yaml_files_umlaut and test_run_inside_role_dir
> +    substituteInPlace src/ansiblelint/file_utils.py \
> +      --replace 'os.path.join(root, name)' 'os.path.normpath(os.path.join(root, name))'
> +    # fixes test_custom_kinds
> +    substituteInPlace src/ansiblelint/file_utils.py \
> +      --replace "if name.endswith('.yaml') or name.endswith('.yml')" ""

Yes, I'll do that
