From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow-wifi: init at 0-unstable-2024-07-25
Date: Sat, 01 Feb 2025 16:27:56 +0000
Message-ID: <259584.rc1938301931@nixpkgs.nixlore.dev>
In-Reply-To: <259584.rc1923667623@nixpkgs.nixlore.dev>
References: <259584@nixpkgs.nixlore.dev> <259584.rc1923667623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259584#discussion_r1938301931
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

They are set by python wrap script during fixup phase, by going through `/nix-support/propagated-build-inputs` recursively.
https://github.com/NixOS/nixpkgs/blob/3a931f3d8027d7390439196237b2cd433b4b6e6c/pkgs/development/interpreters/python/wrap.sh#L105-L123

Unfortunately the wrap phase only wraps executables installed in `bin`, and I can't copy them to `bin` since there are relative dependencies (which aren't executables), and no install or setup script is present, just some python files in a repository. And I didn't want to reimplement the recursive logic to generate PATH and PYTHONPATH for wrapper.

I know it's probably not the best to depend on those variables, since they are kind of internal logic of python wrap (or at least there isn't any documentation about them), also they are used outside of it multiple place in nixpkgs currently.

The other method would be to create custom `setup.py` and inject it, but I thought the approach of copying to `lib` and then manually wrapping it is simpler.

Do you have any other ideas of how it could be done?
