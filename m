From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-directory-server: init at 2.0.0.AM26
Date: Fri, 07 Oct 2022 12:22:15 +0000
Message-ID: <192649.rc990027408@nixpkgs.nixlore.dev>
In-Reply-To: <192649.rc989991840@nixpkgs.nixlore.dev>
References: <192649@nixpkgs.nixlore.dev> <192649.rc989991840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192649#discussion_r990027408
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-directory-server/default.nix b/pkgs/servers/apache-directory-server/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  buildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/java
> +    install -D $src/lib/*.jar $out/share/java
> +    CLASSPATH=$(JARS=($out/share/java/*.jar); IFS=:; echo "''${JARS[*]}")

Great catch! Looking at some other Java packages, I've noticed that they put things in `share/<name>`, so I've done the same.
