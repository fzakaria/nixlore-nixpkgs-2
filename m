From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: init at 3.5.3.223
Date: Mon, 03 Oct 2022 02:43:52 +0000
Message-ID: <194081.rc985346286@nixpkgs.nixlore.dev>
In-Reply-To: <194081.rc985291834@nixpkgs.nixlore.dev>
References: <194081@nixpkgs.nixlore.dev> <194081.rc985291834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194081#discussion_r985346286
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    makeWrapper ${jre}/bin/java $out/bin/hmcl \
> +      --argv0 "hmcl" \
> +      --add-flags "-jar $out/opt/hmcl/hmcl.jar" \
> +      --prefix PATH : ${lib.makeBinPath [ jre ]} \

> Is `jre` really needed in `PATH`? Does the program recursively call itself or something?

This is what allows `hmcl` to find `jre` and launch Minecraft
