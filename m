From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] buildGoPackage: check/delete vendor
Date: Tue, 01 Sep 2020 02:56:56 +0000
Message-ID: <96735.rc480657474@nixpkgs.nixlore.dev>
In-Reply-To: <96735.patch.7ffcf931be13@nixpkgs.nixlore.dev>
References: <96735@nixpkgs.nixlore.dev> <96735.patch.7ffcf931be13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96735#discussion_r480657474
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/livepeer/default.nix b/pkgs/servers/livepeer/default.nix
> @@ -1,30 +1,32 @@
> [...]
> -    rev = version;
> -    sha256 = "07vhw787wq5q4xm7zvswjdsmr20pwfa39wfkgamb7hkrffn3k2ia";
> +    rev = "v${version}";
> +    sha256 = "0qccvnk2yyly7ha9lkcpd6zj5n9xnhdjkl3nllb9xziidsq6p65h";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  # livepeer_cli has a vendoring problem

Out of ~390 `buildGoPackage`s this seems to be the only one that breaks and it's non-trivial to fix.

(The previous version also has issues.)

I'll come back to it after this PR is merged.
