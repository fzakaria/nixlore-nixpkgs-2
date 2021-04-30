From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] createrepo_c: 0.11.1 -> 0.17.1
Date: Fri, 30 Apr 2021 12:33:41 +0000
Message-ID: <120906.rc623841086@nixpkgs.nixlore.dev>
In-Reply-To: <120906.patch.a9d6bc1cdb98@nixpkgs.nixlore.dev>
References: <120906@nixpkgs.nixlore.dev> <120906.patch.a9d6bc1cdb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120906#discussion_r623841086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/createrepo_c/fix-bash-completion-path.patch b/pkgs/tools/package-management/createrepo_c/fix-bash-completion-path.patch
> @@ -1,11 +1,11 @@
> [...]
> + IF (ENABLE_BASHCOMP)
> +     pkg_check_modules(BASHCOMP bash-completion)
> +     IF (BASHCOMP_FOUND)
> +-        execute_process(COMMAND ${PKG_CONFIG_EXECUTABLE} --variable=completionsdir bash-completion OUTPUT_VARIABLE BASHCOMP_DIR OUTPUT_STRIP_TRAILING_WHITESPACE)
> ++        SET(BASHCOMP_DIR "@BASHCOMP_DIR@")
> +         message("Bash completion directory: ${BASHCOMP_DIR}")
> +         INSTALL(FILES createrepo_c.bash DESTINATION ${BASHCOMP_DIR} RENAME createrepo_c)
> +         INSTALL(CODE "

Please add the final new line back.
