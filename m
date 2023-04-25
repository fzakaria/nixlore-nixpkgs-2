From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Tue, 25 Apr 2023 08:47:44 +0000
Message-ID: <221628.rc1176205837@nixpkgs.nixlore.dev>
In-Reply-To: <221628@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1176205837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/jnr-posix/default.nix b/pkgs/development/java-modules/jnr-posix/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +    # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
> +    installPhase = ''
> +      find $out/.m2 -type f -regex '.+\(\.lastUpdated\|resolver-status\.properties\|_remote\.repositories\)' -delete
> +      find $out/.m2 -type f -iname '*.pom' -exec sed -i -e 's/\r\+$//' {} \;
> +    '';
> +
> +    outputHashAlgo = "sha256";

```suggestion
```
Redundant with Sri hashes
