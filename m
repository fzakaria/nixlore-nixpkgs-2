From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: init at 0.6.1
Date: Fri, 12 Aug 2022 21:38:02 +0000
Message-ID: <172385.rc944878404@nixpkgs.nixlore.dev>
In-Reply-To: <172385.rc944822339@nixpkgs.nixlore.dev>
References: <172385@nixpkgs.nixlore.dev> <172385.rc944822339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172385#discussion_r944878404
X-GitHub-Login: amesgen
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

Yes, this is supposed to install a man page, and `man rad` in a `nix-shell` works for me (without having it installed globally). I am on Nix 2.10.3 if that is relevant.
