From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Thu, 28 Oct 2021 19:32:55 +0000
Message-ID: <142850.rc738692083@nixpkgs.nixlore.dev>
In-Reply-To: <142850.patch.49193f4ad3b5@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.patch.49193f4ad3b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r738692083
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      fetchurl {
> +        url = "https://github.com/Virtuslab/scala-cli/releases/download/v${version}/${asset.asset}";
> +        sha256 = asset.sha256;
> +      };
> +
> +  unpackPhase = ''
> +    gzip -d < $src > scala-cli
> +  '';

```suggestion
  unpackPhase = ''
    runHook preUnpack
    gzip -d < $src > scala-cli
    runHook postUnpack
  '';
```
