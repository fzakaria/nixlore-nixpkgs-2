From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fiji: init at 20201104-1356
Date: Thu, 11 Nov 2021 14:21:00 +0000
Message-ID: <145027.rc747538800@nixpkgs.nixlore.dev>
In-Reply-To: <145027.rc747525498@nixpkgs.nixlore.dev>
References: <145027@nixpkgs.nixlore.dev> <145027.rc747525498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145027#discussion_r747538800
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fiji/default.nix b/pkgs/applications/graphics/fiji/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    mkdir -p $out/{bin,fiji,share/pixmaps}
> +
> +    cp -R * $out/fiji
> +    rm -f $out/fiji/jars/imagej-updater-*.jar
> +
> +    # Disgusting hack to stop a local desktop entry being created
> +    makeWrapper ${runtimeShell} $out/bin/fiji \

I also can't bypass the launcher as it has parameters that users have come to expect, e.g. `--headless`
