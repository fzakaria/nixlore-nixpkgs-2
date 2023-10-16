From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olivetin: init at 2023.03.25
Date: Mon, 16 Oct 2023 18:07:03 +0000
Message-ID: <256045.rc1361080196@nixpkgs.nixlore.dev>
In-Reply-To: <256045.patch.50ecedaf8128@nixpkgs.nixlore.dev>
References: <256045@nixpkgs.nixlore.dev> <256045.patch.50ecedaf8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256045#discussion_r1361080196
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/olivetin/default.nix b/pkgs/tools/admin/olivetin/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    url = "https://github.com/OliveTin/OliveTin/releases/download/${version}/OliveTin-${os}-${arch}.tar.gz";
> +    hash = "sha256-s+6Em0r03dicTO4BrgfuaJYog2+USJlvFOGnAw9bD3E=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp OliveTin $out/bin/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm555 OliveTin $out/bin/
    
    runHook postInstall
  '';
```
