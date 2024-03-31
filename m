From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtg-tools: init at 3.12.1
Date: Sun, 31 Mar 2024 20:17:02 +0000
Message-ID: <230394.rc1545796154@nixpkgs.nixlore.dev>
In-Reply-To: <230394.rc1545781176@nixpkgs.nixlore.dev>
References: <230394@nixpkgs.nixlore.dev> <230394.rc1545781176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230394#discussion_r1545796154
X-GitHub-Login: apraga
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

I've switched to substituteInPlace, except for appending to a string that I only know how to do it with sed :/
