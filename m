From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komga: init at 0.157.0
Date: Fri, 12 Aug 2022 16:06:21 +0000
Message-ID: <186309.rc944611688@nixpkgs.nixlore.dev>
In-Reply-To: <186309.patch.42b53d169e74@nixpkgs.nixlore.dev>
References: <186309@nixpkgs.nixlore.dev> <186309.patch.42b53d169e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186309#discussion_r944611688
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/komga/default.nix b/pkgs/servers/komga/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    mkdir -p "$out/share/lib/komga/"
> +    cp -a ${jar} "$out/share/lib/komga/komga.jar"
> +
> +    cat <<EOF > "$out/bin/komga"
> +    #!/bin/sh
> +    ${openjdk11}/bin/java -jar "$out/share/lib/komga/komga.jar"
> +    EOF
> +    chmod +x "$out/bin/komga"

Prefer `makeWrapper` and `jdk11_headless` here.

```suggestion
    makeWrapper ${jdk11_headless}/bin/java $out/bin/komga --add-flags "-jar $out/share/lib/komga.jar"
```
