From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Tue, 05 Jul 2022 00:03:35 +0000
Message-ID: <179963.rc913300355@nixpkgs.nixlore.dev>
In-Reply-To: <179963.patch.54b477a0f606@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev> <179963.patch.54b477a0f606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r913300355
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16702,7 +16702,10 @@ with pkgs;
> [...]
>  
> -  jprofiler = callPackage ../development/tools/java/jprofiler {
> +  jprofiler-agent = callPackage ../development/tools/java/jprofiler/agent.nix {
> +    jdk = jdk11;
> +  };
> +  jprofiler = callPackage ../development/tools/java/jprofiler/ui.nix {
>      jdk = jdk11;
>    };

```suggestion
  jprofiler = callPackage ../development/tools/java/jprofiler/ui.nix {
    jdk = jdk11;
  };
  jprofiler-agent = jprofiler.override {
    componenet = "agent";
  };
```
