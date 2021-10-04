From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Mon, 04 Oct 2021 09:40:49 +0000
Message-ID: <140364.rc721202051@nixpkgs.nixlore.dev>
In-Reply-To: <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.patch.c74221839b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r721202051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
> @@ -0,0 +1,69 @@
> [...]
> +    if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out; fi
> +    EOF
> +  '';
> +
> +  # FIXME: use multiple outputs or return actual JRE package
> +  passthru.jre = result;
> +
> +  passthru.home = result;

```suggestion
  passthru = {
    jre = result;
    home = result;
  };
```
