From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdin-cli: init at 3.6.4
Date: Sun, 15 Aug 2021 09:40:17 +0000
Message-ID: <133178.rc689061390@nixpkgs.nixlore.dev>
In-Reply-To: <133178.patch.fcc699a05159@nixpkgs.nixlore.dev>
References: <133178@nixpkgs.nixlore.dev> <133178.patch.fcc699a05159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133178#discussion_r689061390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/crowdin-cli/default.nix b/pkgs/tools/text/crowdin-cli/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    install -D crowdin-cli.jar $out/lib/crowdin-cli.jar
> +
> +    installShellCompletion --cmd crowdin --bash ./crowdin_completion
> +
> +    makeWrapper ${jre}/bin/java $out/bin/crowdin \
> +      --argv0 crowdin \
> +      --add-flags "-jar $out/lib/crowdin-cli.jar" \
> +      --suffix-each PATH : "${gawk}/bin ${gnugrep}/bin ${git}/bin"

```suggestion
      --prefix PATH : ${lib.makeBinPath [ gawk gnugrep git ]}"
```
