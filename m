From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskell-modules: Fixes build for beam-* and postgresql-simple-migration
Date: Sun, 04 Apr 2021 11:47:41 +0000
Message-ID: <118434.rc606790197@nixpkgs.nixlore.dev>
In-Reply-To: <118434@nixpkgs.nixlore.dev>
References: <118434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118434#discussion_r606790197
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -331,7 +331,7 @@ self: super: {
>    pipes-websockets = dontCheck super.pipes-websockets;
>    posix-pty = dontCheck super.posix-pty; # https://github.com/merijn/posix-pty/issues/12
>    postgresql-binary = dontCheck super.postgresql-binary; # needs a running postgresql server
> -  postgresql-simple-migration = dontCheck super.postgresql-simple-migration;
> +  postgresql-simple-migration = doJailbreak (dontCheck super.postgresql-simple-migration);

Is there an issue / fix for the version constraints for `postgresql-simple-migration` upstream?
