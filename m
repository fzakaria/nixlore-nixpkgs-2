From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fiji: init at 20201104-1356
Date: Thu, 11 Nov 2021 13:48:13 +0000
Message-ID: <145027.rc747513251@nixpkgs.nixlore.dev>
In-Reply-To: <145027.rc747484303@nixpkgs.nixlore.dev>
References: <145027@nixpkgs.nixlore.dev> <145027.rc747484303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145027#discussion_r747513251
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fiji/default.nix b/pkgs/applications/graphics/fiji/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    # Disgusting hack to stop a local desktop entry being created
> +    makeWrapper ${runtimeShell} $out/bin/fiji \
> +      --prefix PATH : ${lib.makeBinPath [ jdk11 ]} \
> +      --set JAVA_HOME ${jdk11.home} \
> +      --add-flags "-c 'exec \$($out/fiji/ImageJ-linux64 --dry-run "\$@")'"
> +
> +    ln $out/fiji/images/icon.png $out/share/pixmaps/fiji.png
> +    ln -s "${desktopItem}/share/applications" $out/share

I did not know that existed - done, and will update my other PRs.
