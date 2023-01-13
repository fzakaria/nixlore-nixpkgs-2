From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.11.0 -> 1.12.3
Date: Fri, 13 Jan 2023 18:04:56 +0000
Message-ID: <210246.rc1069793636@nixpkgs.nixlore.dev>
In-Reply-To: <210246.patch.e7f450a5f789@nixpkgs.nixlore.dev>
References: <210246@nixpkgs.nixlore.dev> <210246.patch.e7f450a5f789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210246#discussion_r1069793636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -14,28 +14,62 @@
> [...]
>      owner = "lightvector";
>      repo = "katago";
>      rev = "v${version}";
> -    sha256 = "sha256-TZKkkYe2PPzgPhItBZBSJDwU3anhsujuCGIYru55OtU=";
> +    sha256 = mixin.${version}.sha256;
>    };
>  
>    fakegit = writeShellScriptBin "git" "echo ${githash}";

```suggestion
  fakegit = writeShellScriptBin "git" "echo ${mixin.${version}.githash}";
```
