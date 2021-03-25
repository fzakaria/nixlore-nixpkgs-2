From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.9.24 -> 0.9.27
Date: Thu, 25 Mar 2021 02:03:27 +0000
Message-ID: <117549.rc600990649@nixpkgs.nixlore.dev>
In-Reply-To: <117549.patch.eda0d785d3a7@nixpkgs.nixlore.dev>
References: <117549@nixpkgs.nixlore.dev> <117549.patch.eda0d785d3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117549#discussion_r600990649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
> @@ -34,7 +34,7 @@ python3Packages.buildPythonApplication rec {
>    doCheck = !stdenv.isDarwin;
>  
>    checkPhase = ''
> -    HOME=$TMPDIR pytest -k 'not test_repath_backslash and not test_os and not test_man_completion and not test_builtins and not test_main and not test_ptk_highlight and not test_pyghooks'
> +    HOME=$TMPDIR pytest -k 'not test_repath_backslash and not test_os and not test_man_completion and not test_builtins and not test_main and not test_ptk_highlight and not test_pyghooks and not test_command_pipeline_capture and not test_git_dirty_working_directory_includes_untracked and not test_dirty_working_directory and not test_vc_get_branch'

Can we convert this into pytestCheckHook?
