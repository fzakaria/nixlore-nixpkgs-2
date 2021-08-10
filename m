From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] java-language-server: init at 0.2.38
Date: Tue, 10 Aug 2021 08:21:17 +0000
Message-ID: <131262.rc685800150@nixpkgs.nixlore.dev>
In-Reply-To: <131262.patch.2335fff33bf3@nixpkgs.nixlore.dev>
References: <131262@nixpkgs.nixlore.dev> <131262.patch.2335fff33bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131262#discussion_r685800150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/java-language-server/default.nix b/pkgs/development/tools/java/java-language-server/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  nativeBuildInputs = [ maven jdk makeWrapper ];
> +
> +  dontConfigure = true;
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    jlink \
> +      ${lib.strings.optionalString (!stdenv.isDarwin) "--module-path './jdks/${platform}/jdk-13/jmods'"} \

```suggestion
      ${lib.optionalString (!stdenv.isDarwin) "--module-path './jdks/${platform}/jdk-13/jmods'"} \
```
