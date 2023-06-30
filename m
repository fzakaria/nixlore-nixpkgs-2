From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coconutbattery: init at 3.9.12
Date: Fri, 30 Jun 2023 15:49:01 +0000
Message-ID: <240621.rc1248019266@nixpkgs.nixlore.dev>
In-Reply-To: <240621.patch.271969a12e4b@nixpkgs.nixlore.dev>
References: <240621@nixpkgs.nixlore.dev> <240621.patch.271969a12e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240621#discussion_r1248019266
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/coconutbattery/default.nix b/pkgs/os-specific/darwin/coconutbattery/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "coconutbattery";
> +  version = "3.9.12";
> +
> +  src = fetchzip {
> +    url = "https://coconut-flavour.com/downloads/coconutBattery_${builtins.replaceStrings [ "." ] [ "" ] version}.zip";

```suggestion
    url = "https://coconut-flavour.com/downloads/coconutBattery_${builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version}.zip";
```
