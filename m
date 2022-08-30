From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Tue, 30 Aug 2022 19:42:55 +0000
Message-ID: <188890.rc958864358@nixpkgs.nixlore.dev>
In-Reply-To: <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r958864358
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    # it.
> +    mkdir -pv $out/bin
> +    cp -a tmcbeans $out
> +    makeWrapper $out/tmcbeans/bin/tmcbeans $out/bin/tmcbeans\
> +      --prefix PATH : ${lib.makeBinPath [ jdk which ]} \
> +      --prefix JAVA_HOME : ${jdk.home} \
> +      --add-flags "--jdkhome ${jdk.home} \
> +      -J-Dawt.useSystemAAFontSettings=on -J-Dswing.aatext=true"

```suggestion
      --add-flags "--jdkhome ${jdk.home}" \
      --add-flags "-J-Dawt.useSystemAAFontSettings=on" \
      --add-flags "-J-Dswing.aatext=true"
```
