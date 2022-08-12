From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: init at 0.6.1
Date: Fri, 12 Aug 2022 20:30:00 +0000
Message-ID: <172385.rc944822339@nixpkgs.nixlore.dev>
In-Reply-To: <172385.patch.342bb0e86c68@nixpkgs.nixlore.dev>
References: <172385@nixpkgs.nixlore.dev> <172385.patch.342bb0e86c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172385#discussion_r944822339
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/radicle-cli/default.nix b/pkgs/applications/version-management/git-and-tools/radicle-cli/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  postInstall = ''
> +    for f in $(find . -name '*.adoc'); do
> +      mf=''${f%.*}
> +      asciidoctor --doctype manpage --backend manpage $f -o $mf
> +      installManPage $mf
> +    done
> +  '';

Is this supposed to install a man page? If so, it didn't work for me. At least not in `nix-shell`
