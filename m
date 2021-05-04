From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinboard-notes-backup: justStaticExecutables, move overrides
Date: Tue, 04 May 2021 10:41:43 +0000
Message-ID: <121670.rc625679354@nixpkgs.nixlore.dev>
In-Reply-To: <121670.r651100294@nixpkgs.nixlore.dev>
References: <121670@nixpkgs.nixlore.dev> <121670.r651100294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121670#discussion_r625679354
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1798,4 +1798,13 @@ self: super: {
> [...]
> +  pinboard-notes-backup = overrideCabal
> +    (generateOptparseApplicativeCompletion "pnbackup" super.pinboard-notes-backup)
> +    (drv: {
> +      postInstall = ''
> +        install -D man/pnbackup.1 $out/share/man/man1/pnbackup.1
> +      '' + (drv.postInstall or "");
> +    });
> +

So, I think technically this belongs into configuration-nix.nix since it’s independent of the specific versions we are using.
