From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-runners: init at unstable-2020-02-02
Date: Fri, 25 Jun 2021 13:47:26 +0000
Message-ID: <128060.rc658777266@nixpkgs.nixlore.dev>
In-Reply-To: <128060.patch.246b757d26c9@nixpkgs.nixlore.dev>
References: <128060@nixpkgs.nixlore.dev> <128060.patch.246b757d26c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128060#discussion_r658777266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala-runners/default.nix b/pkgs/development/compilers/scala-runners/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "dwijnand";
> +    rev = "95e03c9f9de0fe0ab61eeb6dea2a364f9d081d31";
> +    sha256 = "0mvlc6fxsh5d6gsyak9n3g98g4r061n8pir37jpiqb7z00m9lfrx";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/lib
> +    sed -ie "s_\Wcs\W_ ${coursier}/bin/coursier _" scala-runner

```suggestion
    sed -ie "s|\Wcs\W|${coursier}/bin/coursier|" scala-runner
```
