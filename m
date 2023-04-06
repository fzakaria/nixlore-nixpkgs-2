From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meraki-cli: init at 1.5.0
Date: Thu, 06 Apr 2023 18:56:48 +0000
Message-ID: <222266.rc1160150578@nixpkgs.nixlore.dev>
In-Reply-To: <222266.patch.2bac5de0f91d@nixpkgs.nixlore.dev>
References: <222266@nixpkgs.nixlore.dev> <222266.patch.2bac5de0f91d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222266#discussion_r1160150578
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meraki-cli/default.nix b/pkgs/tools/admin/meraki-cli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "meraki-cli";
> +  version = "1.5.0";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub { # We could use fetchFromPypi but it is missing files needed for tests to pass.

Actually I definitely see a `tests` directory in the PyPI source tarball with stuff in it. Are they missing other files when you fetch from PyPI?

`meraki_cli-1.5.0.tar.gz`
```
meraki_cli-1.5.0/
meraki_cli-1.5.0/PKG-INFO
meraki_cli-1.5.0/requirements.txt
meraki_cli-1.5.0/meraki_cli/
meraki_cli-1.5.0/meraki_cli/__init__.py
meraki_cli-1.5.0/meraki_cli/__version__.py
meraki_cli-1.5.0/meraki_cli/__main__.py
meraki_cli-1.5.0/tests/
meraki_cli-1.5.0/tests/test_parser.py
meraki_cli-1.5.0/tests/test_table_ready_dicts.py
meraki_cli-1.5.0/tests/test_nice_table.py
meraki_cli-1.5.0/tests/test_normalize_listofdicts.py
meraki_cli-1.5.0/tests/test_extra_args_to_kwargs.py
meraki_cli-1.5.0/tests/test_args_class.py
meraki_cli-1.5.0/tests/test_helps.py
meraki_cli-1.5.0/tests/test_upgrade.py
meraki_cli-1.5.0/tests/__init__.py
meraki_cli-1.5.0/tests/test_doc_versions.py
meraki_cli-1.5.0/tests/test_is_json.py
meraki_cli-1.5.0/tests/test_output.py
meraki_cli-1.5.0/tests/ParsedArgs.py
meraki_cli-1.5.0/tests/test_stdin.py
meraki_cli-1.5.0/tests/test_translations.py
meraki_cli-1.5.0/tests/test_print_commands.py
meraki_cli-1.5.0/tests/test_check_for_key.py
meraki_cli-1.5.0/tests/test_log_exception.py
meraki_cli-1.5.0/tests/test_build_parser.py
meraki_cli-1.5.0/tests/test_method_params.py
meraki_cli-1.5.0/tests/test_user_agent.py
meraki_cli-1.5.0/tests/test_column_filter.py
meraki_cli-1.5.0/tests/test_object_filter.py
meraki_cli-1.5.0/tests/test_args_from_file.py
meraki_cli-1.5.0/tests/test_main.py
meraki_cli-1.5.0/tests/Function.py
meraki_cli-1.5.0/tests/test_logger.py
meraki_cli-1.5.0/tests/test_clean_args.py
meraki_cli-1.5.0/tests/test_reconcile_args.py
meraki_cli-1.5.0/MANIFEST.in
meraki_cli-1.5.0/README.md
meraki_cli-1.5.0/setup.py
meraki_cli-1.5.0/meraki_cli.egg-info/
meraki_cli-1.5.0/meraki_cli.egg-info/PKG-INFO
meraki_cli-1.5.0/meraki_cli.egg-info/SOURCES.txt
meraki_cli-1.5.0/meraki_cli.egg-info/entry_points.txt
meraki_cli-1.5.0/meraki_cli.egg-info/requires.txt
meraki_cli-1.5.0/meraki_cli.egg-info/top_level.txt
meraki_cli-1.5.0/meraki_cli.egg-info/dependency_links.txt
meraki_cli-1.5.0/setup.cfg
```
