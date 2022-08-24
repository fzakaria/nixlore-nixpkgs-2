From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsysmon: init at 0.1.0
Date: Wed, 24 Aug 2022 19:31:48 +0000
Message-ID: <188042.rc954222349@nixpkgs.nixlore.dev>
In-Reply-To: <188042.patch.5822b984c305@nixpkgs.nixlore.dev>
References: <188042@nixpkgs.nixlore.dev> <188042.patch.5822b984c305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188042#discussion_r954222349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/wsysmon/default.nix b/pkgs/tools/system/wsysmon/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  patches = [
> +    # Prevent CMake from trying to fetch libraries from GitHub
> +    (substituteAll {
> +      src = ./patches/dependencies.patch;
> +      spdlog_src = spdlog.src;
> +    })
> +    # Add an installPhase
> +    ./patches/install.patch

```suggestion
      src = ./dependencies.patch;
      spdlog_src = spdlog.src;
    })
    # Add an installPhase
    ./install.patch
```
