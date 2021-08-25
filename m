From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Wed, 25 Aug 2021 14:14:51 +0000
Message-ID: <133753.rc695796789@nixpkgs.nixlore.dev>
In-Reply-To: <133753.patch.4f1b50734dc8@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev> <133753.patch.4f1b50734dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#discussion_r695796789
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11188,6 +11481,34 @@ let
> [...]
> +    propagatedBuildInputs = [ FileWhich Filechmod LEOCHARREDEBUG Linuxusermod YAML ];
> +    meta = {
> +      description = "Useful subs for coding cli scripts";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];
> +    };
> +  };
> +
> +  LEOCHARREDEBUG = LEOCHARREDebug;

Isn't this a different CPAN package? https://metacpan.org/dist/LEOCHARRE-DEBUG

(While the above does say its deprecated and prefer to use https://metacpan.org/pod/LEOCHARRE::Debug instead, they're still distinct CPAN dists, which might lead to confusion later on esp when versions are considered.)
