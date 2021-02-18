From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist: move to official electron app
Date: Thu, 18 Feb 2021 15:48:49 +0000
Message-ID: <113544.rc578529547@nixpkgs.nixlore.dev>
In-Reply-To: <113544.rc578140419@nixpkgs.nixlore.dev>
References: <113544@nixpkgs.nixlore.dev> <113544.rc578140419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113544#discussion_r578529547
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/todoist-electron/default.nix b/pkgs/applications/misc/todoist-electron/default.nix
> @@ -1,65 +1,51 @@
> [...]
> +  '';
>  
> -    # Desktop item
> -    mkdir -p "$out/share"
> -    rm -r "$out/share/applications"
> -    cp -r "${desktopItem}/share/applications" "$out/share/applications"
> +  postFixup = ''
> +    makeWrapper ${electron_10}/bin/electron $out/bin/${pname} \

No.. I had copied from another appimage-based electron derivation. Changed to `electron`.
