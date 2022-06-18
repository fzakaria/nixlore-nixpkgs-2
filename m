From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluencepot: init at 1.0.0
Date: Sat, 18 Jun 2022 20:52:03 +0000
Message-ID: <178170.rc901014800@nixpkgs.nixlore.dev>
In-Reply-To: <178170.patch.cca80fefc07d@nixpkgs.nixlore.dev>
References: <178170@nixpkgs.nixlore.dev> <178170.patch.cca80fefc07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178170#discussion_r901014800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/confluencepot/default.nix b/pkgs/servers/confluencepot/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace confluencePot.go \
> +      --replace "confluence.html" "$out/share/confluence.html"
> +  '';
> +
> +  postInstall = lib.optionalString (!stdenv.isDarwin) ''
> +    mv $out/bin/confluencePot $out/bin/$pname

```suggestion
    mv $out/bin/confluencePot $out/bin/${pname}
```
