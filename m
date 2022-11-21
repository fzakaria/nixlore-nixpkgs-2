From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gfal2: init at 2.22.2; gfal2-python: init at 1.12.2; gfal2-util: init at 1.8.1
Date: Mon, 21 Nov 2022 18:07:13 +0000
Message-ID: <200100.rc1028377250@nixpkgs.nixlore.dev>
In-Reply-To: <200100.rc1027124243@nixpkgs.nixlore.dev>
References: <200100@nixpkgs.nixlore.dev> <200100.rc1027124243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200100#discussion_r1028377250
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gfal2/default.nix b/pkgs/development/libraries/gfal2/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +, davix-copy
> +, dcap
> +, libssh2
> +, libuuid
> +, xrootd
> +  # Flags
> +, doCheck ? true
> +, ...

I think we want to let nix check arguments validity. If you make a typo in the name, the nix will spew `called with unexpected argument` error at eval time, but only if ellipsis is not not included.
