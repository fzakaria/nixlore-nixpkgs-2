From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Wed, 28 Jun 2023 23:54:00 +0000
Message-ID: <240433.rc1245933013@nixpkgs.nixlore.dev>
In-Reply-To: <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1245933013
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,495 +369,1034 @@ rec {
> [...]
> +      stripAllFlags=" "    # the cctools "strip" command doesn't know "-s"
> +      stripDebugFlags="-S" # the cctools "strip" command does something odd with "-p"
> +    '';
> +  })
> +
> +  # This stage rebuilds Libsystem.
> +  (prevStage:
> +    # previous stage1 stdenv:

```suggestion
    # previous stage-sysctl stdenv:
```
