From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 00:34:27 +0000
Message-ID: <108625.rc553039816@nixpkgs.nixlore.dev>
In-Reply-To: <108625.rc553031974@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev> <108625.rc553031974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#discussion_r553039816
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -92,12 +119,20 @@ in {
> [...]
> +        ; Will be applied in "[redshift]" section
> +        elevation-high=3
> +        elevation-low=-6
> +
> +        ; Using another section
> +        [randr]
> +        screen=0
> +      '';

Look at the `toINI` generator. It writes dictionaries to various formats INI. I think this simplifies everything, because then you can leave everything as Nix sets until the very end where you write to the file.
