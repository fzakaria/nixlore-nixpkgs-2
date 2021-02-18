From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist: move to official electron app
Date: Thu, 18 Feb 2021 05:21:27 +0000
Message-ID: <113544.rc578140419@nixpkgs.nixlore.dev>
In-Reply-To: <113544.patch.483114e7616c@nixpkgs.nixlore.dev>
References: <113544@nixpkgs.nixlore.dev> <113544.patch.483114e7616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113544#discussion_r578140419
X-GitHub-Login: i077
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

Is there a reason you're using `electron_10` instead of `electron` here?
