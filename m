From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-interactive-rebase-tool: actually run tests
Date: Fri, 21 Jul 2023 12:55:58 +0000
Message-ID: <244645.rc1270646066@nixpkgs.nixlore.dev>
In-Reply-To: <244645.rc1270635463@nixpkgs.nixlore.dev>
References: <244645@nixpkgs.nixlore.dev> <244645.rc1270635463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244645#discussion_r1270646066
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-interactive-rebase-tool/default.nix b/pkgs/applications/version-management/git-interactive-rebase-tool/default.nix
> @@ -27,22 +27,24 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    "--skip=external_editor::tests::empty_edit_abort_rebase"
> -    "--skip=external_editor::tests::empty_edit_error"
> -    "--skip=external_editor::tests::empty_edit_noop"
> -    "--skip=external_editor::tests::empty_edit_re_edit_rebase_file"
> -    "--skip=external_editor::tests::empty_edit_undo_and_edit"
> +  # Compilation during tests fails if this env var is not set.
> +  preCheck = "export GIRT_BUILD_GIT_HASH=${version}";
> +  postCheck = "unset GIRT_BUILD_GIT_HASH";

Disagree, since this is effectively a hack just for the dev/test build, we should unset it right after the corresponding phase IMHO.
