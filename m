From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] keycloak: add support for plugins
Date: Sun, 03 Oct 2021 20:03:55 +0000
Message-ID: <140406.rc720879682@nixpkgs.nixlore.dev>
In-Reply-To: <140406.patch.8e317c16309c@nixpkgs.nixlore.dev>
References: <140406@nixpkgs.nixlore.dev> <140406.patch.8e317c16309c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140406#discussion_r720879682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/maven-fod.nix b/pkgs/development/java-modules/maven-fod.nix
> @@ -0,0 +1,59 @@
> [...]
> +    name = "${pname}-${version}-maven-deps";
> +    inherit src;
> +
> +    buildInputs = [
> +      maven
> +    ];
> +
> +    buildPhase = "mvn package -Dmaven.repo.local=$out/.m2 -P desktop,all-platforms";

```suggestion
    buildPhase = ''
      mvn package -Dmaven.repo.local=$out/.m2 -P desktop,all-platforms
    '';
```
