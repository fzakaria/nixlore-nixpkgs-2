From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.lsp-bridge: init at 20230309.554
Date: Sat, 11 Mar 2023 19:04:14 +0000
Message-ID: <219993.rc1133134819@nixpkgs.nixlore.dev>
In-Reply-To: <219993.patch.861156414d40@nixpkgs.nixlore.dev>
References: <219993@nixpkgs.nixlore.dev> <219993.patch.861156414d40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219993#discussion_r1133134819
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  commit = rev;
> +
> +  patches = [
> +    # Hardcode the python dependencies needed for lsp-bridge, so users
> +    # don't have to modify their global environment
> +    (substituteAll {
> +      src = ./hardcode-python-dependencies.patch;
> +      inherit python;

```suggestion
      python = python.interpreter;
```

Just a suggestion.
