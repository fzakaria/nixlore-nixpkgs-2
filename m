From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinboard-notes-backup: justStaticExecutables, move overrides
Date: Tue, 04 May 2021 10:49:33 +0000
Message-ID: <121670.rc625683465@nixpkgs.nixlore.dev>
In-Reply-To: <121670.rc625679354@nixpkgs.nixlore.dev>
References: <121670@nixpkgs.nixlore.dev> <121670.rc625679354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121670#discussion_r625683465
X-GitHub-Login: sternenseemann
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

I mean there is no technical distinction, it is purely semantic (they are always both applied). Since this is inconsistently handled we may want to get rid of this at some point, but I guess, I'm gonna move this one.
