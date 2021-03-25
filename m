From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Thu, 25 Mar 2021 11:50:18 +0000
Message-ID: <117447.rc601415253@nixpkgs.nixlore.dev>
In-Reply-To: <117447.rc600778734@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev> <117447.rc600778734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#discussion_r601415253
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +  executableToolDepends = [ alex makeWrapper ];
> +  postInstall = ''
> +    mkdir -p $out/share/koka/v${version}
> +    cp -a lib $out/share/koka/v${version}
> +    cp -a contrib $out/share/koka/v${version}
> +    cp -a kklib $out/share/koka/v${version}
> +    wrapProgram "$out/bin/koka" \

I could set it to buildPackages.stdenv.cc`
