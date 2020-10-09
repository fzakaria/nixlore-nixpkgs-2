From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Fri, 09 Oct 2020 18:21:55 +0000
Message-ID: <100085.rc502600941@nixpkgs.nixlore.dev>
In-Reply-To: <100085.rc502577293@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev> <100085.rc502577293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#discussion_r502600941
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/miranda/default.nix b/pkgs/development/compilers/miranda/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/lib
> +    mkdir -p $out/share/man/man1
> +    cp mira $out/bin
> +    cp mira.1 $out/share/man/man1
> +    cp -pPR miralib $out/lib
> +  '';
> +
> +  buildInputs = [ gcc ];

Looks like `dontStrip = true;` didn't work, might be linked a different way?
