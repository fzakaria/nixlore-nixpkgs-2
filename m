From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unciv: init at 3.12.8
Date: Sat, 31 Oct 2020 17:26:08 +0000
Message-ID: <91123.rc515519236@nixpkgs.nixlore.dev>
In-Reply-To: <91123.rc503450224@nixpkgs.nixlore.dev>
References: <91123@nixpkgs.nixlore.dev> <91123.rc503450224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91123#discussion_r515519236
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unciv/default.nix b/pkgs/games/unciv/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p $out/opt
> +    cp ${src} $out/opt/Unciv.jar
> +
> +    ${desktopItem.buildCommand}
> +
> +    makeWrapper ${jre}/bin/java $out/bin/unciv \
> +      --prefix LD_LIBRARY_PATH : ${envLibPath} \
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ jre ]} \

And that is exactly what I want. User executes `unciv` and it start java with proper parameters including -jar parameter pointing to jar archive with Unciv.
