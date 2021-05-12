From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.ansible-lint: 5.0.2 -> 5.0.8
Date: Wed, 12 May 2021 03:05:57 +0000
Message-ID: <122442.rc630692845@nixpkgs.nixlore.dev>
In-Reply-To: <122442.patch.4c83ff5e1278@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev> <122442.patch.4c83ff5e1278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442#discussion_r630692845
X-GitHub-Login: mweinelt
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

Can you open up issues upstream and reference them here? I think that is all that is left to do.
