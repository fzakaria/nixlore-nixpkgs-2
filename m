From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-directory-server: init at 2.0.0.AM26
Date: Fri, 07 Oct 2022 11:40:39 +0000
Message-ID: <192649.rc989993130@nixpkgs.nixlore.dev>
In-Reply-To: <192649@nixpkgs.nixlore.dev>
References: <192649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192649#discussion_r989993130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/janusgraph/default.nix b/pkgs/servers/janusgraph/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/java
> +    install -D $src/lib/*.jar $out/share/java
> +    cd $src
> +    find conf scripts -type f -exec install -D {} $out/share/{} \;
> +
> +    JANUSGRAPH_LIB=$out/share/java
> +    CP=""

Normally we use lowercase variables to not confuse them with envs.
