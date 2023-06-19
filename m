From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.6.0
Date: Mon, 19 Jun 2023 07:33:27 +0000
Message-ID: <237912.rc1233641470@nixpkgs.nixlore.dev>
In-Reply-To: <237912.rc1233352122@nixpkgs.nixlore.dev>
References: <237912@nixpkgs.nixlore.dev> <237912.rc1233352122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237912#discussion_r1233641470
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
> @@ -1,19 +1,20 @@
> [...]
>      fetchSubmodules = true;
>    };
>  
> -  buildInputs = [ linux-pam ];
> -  makeFlags = [ "FLAGS=-Wno-error" ];
> +  hardeningDisable = [ "all" ];
> +  nativeBuildInputs = [ git ];
> +  buildInputs = [ libxcb linux-pam ];

As far as I understand it, `native*` contain packages from which binaries need to be run during the respective phases. That's not the case with `libxcb`, it's just a library that `ly` compiles against.
