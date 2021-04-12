From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail: fix calling ext. applications
Date: Mon, 12 Apr 2021 22:47:11 +0000
Message-ID: <108824.rc612002235@nixpkgs.nixlore.dev>
In-Reply-To: <108824.rc611288047@nixpkgs.nixlore.dev>
References: <108824@nixpkgs.nixlore.dev> <108824.rc611288047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108824#discussion_r612002235
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kmail.nix b/pkgs/applications/kde/kmail.nix
> @@ -18,13 +18,21 @@ mkDerivation {
> [...]
>    propagatedUserEnvPkgs = [ kdepim-runtime kwallet akonadi ];
> +  postFixup = ''
> +    wrapProgram "$out/bin/kmail" \
> +      --prefix PATH : "${lib.makeBinPath [ akonadi-import-wizard ]}" \
> +      --prefix PATH : "${lib.makeBinPath [ kaddressbook ]}" \
> +      --prefix PATH : "${lib.makeBinPath [ kleopatra ]}" \
> +      --prefix PATH : "${lib.makeBinPath [ kmail-account-wizard ]}" \
> +      --prefix PATH : "${lib.makeBinPath [ pim-data-exporter ]}"

TIL & fixed!
