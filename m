From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skipper: init at 3.2.25.1701
Date: Thu, 18 Mar 2021 23:29:58 +0000
Message-ID: <99233.rc597309226@nixpkgs.nixlore.dev>
In-Reply-To: <99233.rc530017271@nixpkgs.nixlore.dev>
References: <99233@nixpkgs.nixlore.dev> <99233.rc530017271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99233#discussion_r597309226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/inventic/skipper.nix b/pkgs/applications/editors/inventic/skipper.nix
> @@ -0,0 +1,65 @@
> [...]
> +    mv ./* $out/opt
> +
> +    makeWrapper $out/opt/Skipper $out/bin/skipper \
> +      --prefix LD_LIBRARY_PATH : ${makeLibraryPath runtimeDependencies}
> +  '';
> +
> +  postFixup = ''
> +    wrapQtApp $out/opt/Skipper

wrapQtApp uses internally makeWrapper and we can pass the arguments it uses to the same wrapper that already sets LD_LIBRARY_PATH.
