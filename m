From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: refactor package builder in separate expression
Date: Sun, 06 Aug 2023 20:10:30 +0000
Message-ID: <247550.rc1285257711@nixpkgs.nixlore.dev>
In-Reply-To: <247550.rc1285247735@nixpkgs.nixlore.dev>
References: <247550@nixpkgs.nixlore.dev> <247550.rc1285247735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247550#discussion_r1285257711
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  # mirrors
> +, texliveMirrors
> +}:
> +
> +pname:
> +
> +{ revision
> +, version ? toString revision

I mean, I think they were trying to save as much as possible on the storage size of `tlpdb.nix` inside Nixpkgs. I remember there was even a comment about using a truncated sha1 as fixed hash, but it must have been ages ago. I suppose we don't have this problem now. Still, I'd rather not touch `tlpdb.nix` right now to keep the PR small. I am happy to do it later, especially if it improves the evaluation speed.

(For clarity, the code inside `buildTeXPackage` is essentially the same code that was in `default.nix`, with only minor simplifications.)
