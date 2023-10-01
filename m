From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] libreoffice: updates + updateScript + reformat
Date: Sun, 01 Oct 2023 13:00:54 +0000
Message-ID: <257853.rc1342133051@nixpkgs.nixlore.dev>
In-Reply-To: <257853.rc1342006909@nixpkgs.nixlore.dev>
References: <257853@nixpkgs.nixlore.dev> <257853.rc1342006909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257853#discussion_r1342133051
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/update.sh b/pkgs/applications/office/libreoffice/update.sh
> @@ -0,0 +1,72 @@
> [...]
> +done
> +
> +# We don't use `nix-prefetch --output nix` here, because we want the know the
> +# output path, and we want the tarball to actually exist in the /nix/store, to
> +# then extract the `download.lst` file for ../generate-libreoffice-srcs.py.
> +main_path_hash=($(nix-prefetch-url --print-path $baseurl/libreoffice-$full_version.tar.xz))
> +echo "{" > main.nix
> +echo "  sha256 = "\"${main_path_hash[0]}'";' >> main.nix

> Why not to get rid of `nix-prefetch`, then? The main repo looks abandoned, and the precise pull request that would allow `hash` was not accepted more than one year.
> 
> [msteen/nix-prefetch#43](https://github.com/msteen/nix-prefetch/pull/43)

You have a point. Still though, `nix-prefetch-url` always uses `sha256` in base 16, so I'll have to use `sha256` key in the generated nix files.

I fixed this in a rebase.
