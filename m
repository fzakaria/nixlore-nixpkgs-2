From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] keycloak: add support for plugins
Date: Mon, 04 Oct 2021 08:54:58 +0000
Message-ID: <140406.rc721166445@nixpkgs.nixlore.dev>
In-Reply-To: <140406.patch.8e317c16309c@nixpkgs.nixlore.dev>
References: <140406@nixpkgs.nixlore.dev> <140406.patch.8e317c16309c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140406#discussion_r721166445
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/maven-fod.nix b/pkgs/development/java-modules/maven-fod.nix
> @@ -0,0 +1,55 @@
> [...]
> +    inherit src;
> +
> +    buildInputs = [
> +      maven
> +    ];
> +
> +    buildPhase = ''
> +      mvn package -Dmaven.repo.local=$out/.m2 -P desktop,all-platforms

Maybe we should make the list of profiles (`desktop,all-platforms` in the case of `dbeaver`) configurable? Same for the `buildPhase`.

I'm not entirely sure if maven cares if a profile does not exist. At least a warning is logged when trying to build a non-existing profile (in this case `scim-for-keycloak`):

```
[WARNING] The requested profile "desktop" could not be activated because it does not exist.
[WARNING] The requested profile "all-platforms" could not be activated because it does not exist.
```
