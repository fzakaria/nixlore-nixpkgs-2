From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] libreoffice: updates + updateScript + reformat
Date: Sat, 30 Sep 2023 20:41:16 +0000
Message-ID: <257853.rc1342006909@nixpkgs.nixlore.dev>
In-Reply-To: <257853.patch.582e1924c9e1@nixpkgs.nixlore.dev>
References: <257853@nixpkgs.nixlore.dev> <257853.patch.582e1924c9e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257853#discussion_r1342006909
X-GitHub-Login: AndersonTorres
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

it can be `hash` instead.
