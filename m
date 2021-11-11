From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fiji: init at 20201104-1356
Date: Thu, 11 Nov 2021 14:03:36 +0000
Message-ID: <145027.rc747525498@nixpkgs.nixlore.dev>
In-Reply-To: <145027.patch.7b25314c0aec@nixpkgs.nixlore.dev>
References: <145027@nixpkgs.nixlore.dev> <145027.patch.7b25314c0aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145027#discussion_r747525498
X-GitHub-Login: thiagokokada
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

I don't understand why this hack is needed. Can't you simply delete the `.desktop` file instead from `$out/share` :thinking: ?
