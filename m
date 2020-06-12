From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: recompile bytecode for reproducibility
Date: Fri, 12 Jun 2020 23:37:13 +0000
Message-ID: <90208.rc439680437@nixpkgs.nixlore.dev>
In-Reply-To: <90208.patch.818cf7827bd5@nixpkgs.nixlore.dev>
References: <90208@nixpkgs.nixlore.dev> <90208.patch.818cf7827bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90208#discussion_r439680437
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh b/pkgs/development/interpreters/python/hooks/python-recompile-bytecode-hook.sh
> @@ -0,0 +1,27 @@
> +# Setup hook for recompiling bytecode.
> +# https://github.com/NixOS/nixpkgs/issues/81441
> +echo "Sourcing python-recompile-bytecode-hook.sh"
> +
> +# Check if we have two packages with the same name in the closure and fail.
> +# If this happens, something went wrong with the dependencies specs.
> +# Intentionally kept in a subdirectory, see catch_conflicts/README.md.

rewrite, looks like it was copied from checkConflicts hook
