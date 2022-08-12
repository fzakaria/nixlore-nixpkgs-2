From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komga: init at 0.157.0
Date: Fri, 12 Aug 2022 16:34:47 +0000
Message-ID: <186309.rc944634105@nixpkgs.nixlore.dev>
In-Reply-To: <186309.rc944605002@nixpkgs.nixlore.dev>
References: <186309@nixpkgs.nixlore.dev> <186309.rc944605002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186309#discussion_r944634105
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/komga/default.nix b/pkgs/servers/komga/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    cp -a ${jar} "$out/share/lib/komga/komga.jar"
> +
> +    cat <<EOF > "$out/bin/komga"
> +    #!/bin/sh
> +    ${openjdk11}/bin/java -jar "$out/share/lib/komga/komga.jar"
> +    EOF
> +    chmod +x "$out/bin/komga"
> +  '';

Agreed out of band that installPhase was the proper way to do this.
