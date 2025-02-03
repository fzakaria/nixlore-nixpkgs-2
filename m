From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow-wifi: init at 0-unstable-2024-07-25
Date: Mon, 03 Feb 2025 21:00:12 +0000
Message-ID: <259584.rc1940017078@nixpkgs.nixlore.dev>
In-Reply-To: <259584.rc1923667623@nixpkgs.nixlore.dev>
References: <259584@nixpkgs.nixlore.dev> <259584.rc1923667623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259584#discussion_r1940017078
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparrow-wifi/package.nix b/pkgs/by-name/sp/sparrow-wifi/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +
> +  dontWrapQtApps = true;
> +
> +  postFixup = ''
> +    makeWrapperArgs+=(
> +      --chdir "$out/lib/sparrow-wifi/"
> +      --prefix PATH ':' "$program_PATH"
> +      --prefix PYTHONPATH ':' "$program_PYTHONPATH"

But it will still have to be wrapped with QT args, and PATH, at which point it would become even more complicated. Setting a custom python.withPackages will only solve PYTHONPATH wrapping.

Perhaps adding a small `pyproject.toml` would be much simpler, or wrapping it manually as I have done in this PR.
