From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init phetch
Date: Sun, 18 Sep 2022 20:39:10 +0000
Message-ID: <191715.rc973772508@nixpkgs.nixlore.dev>
In-Reply-To: <191715.patch.070069676ea1@nixpkgs.nixlore.dev>
References: <191715@nixpkgs.nixlore.dev> <191715.patch.070069676ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191715#discussion_r973772508
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gopher/phetch/default.nix b/pkgs/applications/networking/gopher/phetch/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  postInstall = ''
> +    make manual
> +    mkdir -p $out $man/share/man/man1
> +    install -m644 doc/phetch.1 $man/share/man/man1
> +  '';
> +
> +  doCheck = false;

The tests don't even compile, but the program works. You might want to add a comment as to why the tests are disabled.
