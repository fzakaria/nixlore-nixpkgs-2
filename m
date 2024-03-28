From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtg-tools: init at 3.12.1
Date: Thu, 28 Mar 2024 00:04:30 +0000
Message-ID: <230394.rc1542166924@nixpkgs.nixlore.dev>
In-Reply-To: <230394@nixpkgs.nixlore.dev>
References: <230394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230394#discussion_r1542166924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/rtg-tools/default.nix b/pkgs/applications/science/biology/rtg-tools/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp installer/rtg $out/bin/
> +  '';
> +
> +  fixupPhase = ''
> +    # Use a location outside nix (must be writable)
> +    sed -i 's|$THIS_DIR/rtg.cfg|$HOME/.rtg.cfg|g' $out/bin/rtg
> +    # Use nix java
> +    sed -i 's|RTG_JAVA="java".*|RTG_JAVA="${jdk}/lib/openjdk/bin/java"  # Nix Path to java|' $out/bin/rtg

```suggestion
    sed -i 's|RTG_JAVA="java".*|RTG_JAVA="${jdk}/lib/openjdk/bin/java"|' $out/bin/rtg
```
