From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gprojector: init at 3.0.2
Date: Sat, 15 Jan 2022 18:46:42 +0000
Message-ID: <154932.rc785341275@nixpkgs.nixlore.dev>
In-Reply-To: <154932.patch.77dfa90e1d66@nixpkgs.nixlore.dev>
References: <154932@nixpkgs.nixlore.dev> <154932.patch.77dfa90e1d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154932#discussion_r785341275
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gprojector/default.nix b/pkgs/applications/science/astronomy/gprojector/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  dontFixup = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share
> +    cp -r $src/jars $out/share/java
> +    cp -r $desktopItem/share/applications $out/share/applications
> +    makeWrapper ${jre}/bin/java $out/bin/gprojector --add-flags "-Xms512M -Xmx2000M -jar $out/share/java/G.Projector.jar"

Maybe top level parameter:
`extraJavaOpts ? "-Xms512M -Xmx2000M"`
to make it possible to override if needed.
