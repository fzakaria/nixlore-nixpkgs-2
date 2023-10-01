From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] libreoffice: updates + updateScript + reformat
Date: Sun, 01 Oct 2023 09:12:09 +0000
Message-ID: <257853.rc1342104551@nixpkgs.nixlore.dev>
In-Reply-To: <257853.rc1342006909@nixpkgs.nixlore.dev>
References: <257853@nixpkgs.nixlore.dev> <257853.rc1342006909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257853#discussion_r1342104551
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

> it can be `hash` instead.

I was thinking about it, but apparently `nix-prefetch-url` prints the sha256 in base 16, and not 64. I'm not sure how to convert between the two, and I wanted to have consistency among all files `main.nix` `help.nix` and `translations.nix`. `nix-prefetch` writes `sha256` and not `hash`, but uses base 64 and I couldn't find a way to change that behavior.
