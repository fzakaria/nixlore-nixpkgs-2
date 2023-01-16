From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lilypond, lilypond-unstable: bump version, add passthru.updateScript
Date: Mon, 16 Jan 2023 21:04:38 +0000
Message-ID: <207727.rc1071578392@nixpkgs.nixlore.dev>
In-Reply-To: <207727.patch.e4152a6f6bd4@nixpkgs.nixlore.dev>
References: <207727@nixpkgs.nixlore.dev> <207727.patch.e4152a6f6bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207727#discussion_r1071578392
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/update.sh b/pkgs/misc/lilypond/update.sh
> @@ -0,0 +1,25 @@
> [...]
> +    ATTR="lilypond"
> +    FILE="$(dirname "${BASH_SOURCE[@]}")/default.nix"
> +    QUERY="VERSION_STABLE="
> +fi
> +
> +# update version
> +PREV=$(nix eval --raw -f default.nix $ATTR.version)
> +NEXT=$(curl -s https://raw.githubusercontent.com/lilypond/lilypond/master/VERSION | grep "$QUERY" | cut -d= -f2)

should we prefer https://git.savannah.gnu.org/gitweb/?p=lilypond.git or https://gitlab.com/lilypond/lilypond instead?

ref: https://lilypond.org/development.html
