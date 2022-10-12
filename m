From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Wed, 12 Oct 2022 07:26:57 +0000
Message-ID: <195359.rc993089101@nixpkgs.nixlore.dev>
In-Reply-To: <195359.r1138554320@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev> <195359.r1138554320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r993089101
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/patch-activation-hooks.section.md b/doc/hooks/patch-activation-hooks.section.md
> @@ -0,0 +1,51 @@
> [...]
> +
> +It inserts two sections of codes into the beginning and the end of the script:
> +the former inserts a `PATH` prefix, while the latter clears it up.
> +This way, the original commands will have access to the executables needed,
> +but how `PATH` variable is changed by the script remains the same after patching.
> +
> +A stack is used to record the inserted `PATH` prefixes when patched multiple times,
> +so that a patched activation script can correctly source another patched script.

Not sure if the implementation detail is all that important, and while I don't oppose including it, I think it can be shorter. Don't have a concrete suggestion though, sorry. Maybe something like "For each supported shell, creates a context with a `PATH` prefix for the given script, which is exited when the script ends, and allows nested contexts" (but this may be thought in a too Pythonic way).
