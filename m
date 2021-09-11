From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Sat, 11 Sep 2021 13:22:01 +0000
Message-ID: <137003.rc706612626@nixpkgs.nixlore.dev>
In-Reply-To: <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.patch.4af0df7bebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r706612626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jigasi/default.nix b/pkgs/servers/jigasi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook preInstall
> +    substituteInPlace usr/share/${pname}/${pname}.sh \
> +      --replace "exec java" "exec ${jre_headless}/bin/java"
> +
> +    mkdir -p $out/{share,bin}
> +    mv usr/share/${pname} $out/share/
> +    mv etc $out/
> +    ln -s $out/share/${pname}/${pname}.sh $out/bin/${pname}

```suggestion
    mv usr/share/jigasi $out/share/
    mv etc $out/
    ln -s $out/share/jigasi/jigasi.sh $out/bin/${pname}
```
