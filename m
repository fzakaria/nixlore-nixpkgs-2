From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtg-tools: init at 3.12.1
Date: Sun, 31 Mar 2024 18:53:27 +0000
Message-ID: <230394.rc1545781176@nixpkgs.nixlore.dev>
In-Reply-To: <230394.patch.7629ea877f83@nixpkgs.nixlore.dev>
References: <230394@nixpkgs.nixlore.dev> <230394.patch.7629ea877f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230394#discussion_r1545781176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtg-tools/package.nix b/pkgs/by-name/rt/rtg-tools/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    # Use a location outside nix (must be writable)
> +    sed -i '/USER_JAVA_OPTS=$RTG_JAVA_OPTS/a  mkdir -p $HOME/.config/rtg-tools'  $out/bin/rtg
> +    sed -i 's|$THIS_DIR/rtg.cfg|$HOME/.config/rtg-tools/rtg.cfg|g' $out/bin/rtg
> +    # Use nix java
> +    sed -i 's|RTG_JAVA="java".*|RTG_JAVA="${jdk}/lib/openjdk/bin/java"|' $out/bin/rtg

Since we just do simple string replacement here, we should use substituteInPlace with --replace-fail to notice, if the pattern no longer matches.
