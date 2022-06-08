From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Wed, 08 Jun 2022 12:30:50 +0000
Message-ID: <121015.rc892298865@nixpkgs.nixlore.dev>
In-Reply-To: <121015.patch.b7b86c4f548d@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev> <121015.patch.b7b86c4f548d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#discussion_r892298865
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -945,7 +945,70 @@ This runs the strip command on installed binaries and libraries. This removes un
> [...]
> +
> +`#!/usr/bin/env` gets special treatment: `#!/usr/bin/env python` is rewritten to `/nix/store/<hash>/bin/python`.
> +
> +Interpreter paths that point to a valid Nix store location are not changed.
> +
> +::: note
> +A script file must be marked as executable, otherwise it will not be
> +considered. [Trivial Builders](#chap-trivial-builders) do this automatically where appropriate.

> Trivial Builders] do this automatically where appropriate

It might not be clear what appropriate means.

And I am not really sure how trivial builders are relevant when they use a custom `buildCommand` so the outpu fixup hook would not run and calling it manually would probably be more complicated than using the implicit shebang or typing it explicitly.
