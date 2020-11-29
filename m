From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRubyGem: fix to support bundler install --redownload
Date: Sun, 29 Nov 2020 04:55:41 +0000
Message-ID: <104977.rc532155676@nixpkgs.nixlore.dev>
In-Reply-To: <104977.patch.cac20fb217e4@nixpkgs.nixlore.dev>
References: <104977@nixpkgs.nixlore.dev> <104977.patch.cac20fb217e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104977#discussion_r532155676
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
> @@ -49,6 +49,11 @@ lib.makeOverridable (
>  , propagatedUserEnvPkgs ? []
>  , buildFlags ? []
>  , passthru ? {}
> +# bundler expects gems to be stored in the cache directory for certain actions
> +# such as `bundler install --redownload`.
> +# At the cost of increasing the store size, you can keep the gems to have closer
> +# alignment with what Bundler expects.
> +, keepGemCache ? false

@zimbatm actually decided to keep it default false largely because I rather see this merged sooner
(trying to upstream my personal fixes).
