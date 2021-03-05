From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: cross-compilation fixes
Date: Fri, 05 Mar 2021 14:37:41 +0000
Message-ID: <115195.rc588341817@nixpkgs.nixlore.dev>
In-Reply-To: <115195.patch.bee4bf5a4c11@nixpkgs.nixlore.dev>
References: <115195@nixpkgs.nixlore.dev> <115195.patch.bee4bf5a4c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115195#discussion_r588341817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
> @@ -83,111 +70,120 @@ let
> [...]
> -        repo = "nimble";
> -        rev = "v" + version;
> -        sha256 = "1idb4r0kjbqv16r6bgmxlr13w2vgq5332hmnc8pjbxiyfwm075x8";
> -      };
> +    src = fetchFromGitHub {
> +      owner = "nim-lang";
> +      repo = "nimble";
> +      rev = "v" + version;

```suggestion
      rev = "v${version}";
```
