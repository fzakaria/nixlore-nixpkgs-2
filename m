From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nailgun: split into client and server
Date: Fri, 06 Jan 2023 15:10:02 +0000
Message-ID: <204732.rc1063514315@nixpkgs.nixlore.dev>
In-Reply-To: <204732.patch.3c70b00f18e9@nixpkgs.nixlore.dev>
References: <204732@nixpkgs.nixlore.dev> <204732.patch.3c70b00f18e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204732#discussion_r1063514315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nailgun/default.nix b/pkgs/development/tools/nailgun/default.nix
> @@ -8,33 +8,56 @@ let
> [...]
> +    nativeBuildInputs = [ makeWrapper ];
>  
> -  postInstall = ''
> +    meta = {
> +      inherit license homepage platforms maintainers;
> +      description = "Server for running Java programs from the command line without incurring the JVM startup overhead";
> +      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> +    };

```suggestion
    meta = commonMeta // {
      description = "Server for running Java programs from the command line without incurring the JVM startup overhead";
      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
    };
```
