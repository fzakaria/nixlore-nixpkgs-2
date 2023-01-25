From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detekt: init at 1.22.0
Date: Wed, 25 Jan 2023 11:09:46 +0000
Message-ID: <211352.rc1086503474@nixpkgs.nixlore.dev>
In-Reply-To: <211352.rc1086447701@nixpkgs.nixlore.dev>
References: <211352@nixpkgs.nixlore.dev> <211352.rc1086447701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211352#discussion_r1086503474
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    makeWrapper ${jre_headless}/bin/java $out/bin/${pname} --add-flags "-jar $src"

Referencing $src would cause the built store path ($out) to depend on another store path ($src), and the reference is hidden inside the wrapper script, causing confusion especially when the users would like to do something with the jar (running it with a custom jre, etc.)
