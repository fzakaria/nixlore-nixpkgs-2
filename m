From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxd: reduce closure size by splitting it into it's own output
Date: Sun, 10 Dec 2023 19:11:33 +0000
Message-ID: <254766.rc1421801736@nixpkgs.nixlore.dev>
In-Reply-To: <254766.patch.e05a981d057a@nixpkgs.nixlore.dev>
References: <254766@nixpkgs.nixlore.dev> <254766.patch.e05a981d057a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254766#discussion_r1421801736
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
> @@ -14,12 +16,21 @@ rec {
> [...]
> -    '';
> +  # Use man from $PATH; escape sequences are still problematic.
> +  postPatch = ''
> +    substituteInPlace runtime/ftplugin/man.vim \
> +      --replace "/usr/bin/man " "man "
> +  '';
> +
> +  # done here instead of postFixup to move manpage not back

> done here instead of postFixup to move manpage not back

This was difficult for me to read. Reword please?
