From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] detekt: init at 1.22.0
Date: Fri, 16 Dec 2022 20:05:01 +0000
Message-ID: <205421.rc1051117426@nixpkgs.nixlore.dev>
In-Reply-To: <205421.patch.4ff5fe8b109d@nixpkgs.nixlore.dev>
References: <205421@nixpkgs.nixlore.dev> <205421.patch.4ff5fe8b109d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205421#discussion_r1051117426
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  preBuild = ''
> +    export JAVA_HOME=${jre_headless}
> +  '';
> +
> +  installPhase = ''
> +    ./gradlew :detekt-cli:distZip
> +    mkdir $out
> +    unzip detekt-cli/build/distributions/detekt-cli-1.22.0.zip -d $out

```suggestion
    unzip detekt-cli/build/distributions/detekt-cli-${version}.zip -d $out
```
