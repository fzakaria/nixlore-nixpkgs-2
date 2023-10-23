From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Mon, 23 Oct 2023 17:03:30 +0000
Message-ID: <256153.rc1368993182@nixpkgs.nixlore.dev>
In-Reply-To: <256153.rc1359841860@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.rc1359841860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1368993182
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/runinmkshell.section.md b/doc/builders/special/runinmkshell.section.md
> @@ -0,0 +1,64 @@
> [...]
> + attrset of the arguments for `mkShell` or the list of the packages.
> +* `prelude`: Code to be pasted just before the script runs the command
> + passed with the arguments. It has access to the arguments using the
> + standard variables such as `$@`.
> +
> +## Function result {#sec-pkgs-runInMkShell-result}
> +
> +This function will always generate a executable script.

> checks if it's being sourced

Then you could symlink the `.sh` file to the executable.

My main point is that a directory can serve more purposes. For instance, `shell.env` could be the backend for `nix print-dev-env`, to support other shells, IDE extensions, ...
That's a bit more work to extract those variables, which is why I'm suggesting to do it later, but leave an "empty spot" for it in the output by making it a directory.
