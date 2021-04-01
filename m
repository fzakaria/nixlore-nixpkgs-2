From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] num-utils: init at 0.5
Date: Thu, 01 Apr 2021 00:32:08 +0000
Message-ID: <118185.rc605303722@nixpkgs.nixlore.dev>
In-Reply-To: <118185.rc605290117@nixpkgs.nixlore.dev>
References: <118185@nixpkgs.nixlore.dev> <118185.rc605290117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118185#discussion_r605303722
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/num-utils/default.nix b/pkgs/tools/text/num-utils/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  buildInputs = [ perl ];
> +
> +  patchPhase = ''
> +    sed -i -e 's|-o 0 -g 0||' Makefile
> +  '';
> +  makeFlags = [ "TOPDIR=\${out}" "PERL=${perl}/bin/perl" ];

It's both; the Makefile bakes the path into the installed scripts.
