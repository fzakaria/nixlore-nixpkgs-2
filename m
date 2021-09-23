From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: init at 1.0.5
Date: Thu, 23 Sep 2021 00:06:38 +0000
Message-ID: <139018.rc714392003@nixpkgs.nixlore.dev>
In-Reply-To: <139018.patch.9f08c2d4b9e0@nixpkgs.nixlore.dev>
References: <139018@nixpkgs.nixlore.dev> <139018.patch.9f08c2d4b9e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139018#discussion_r714392003
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "sha256-pa9i65ndx8LMTMRXyL2GXCauM6Q8gAb16zGOylQFwL0=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make install PREFIX=$out
> +    runHook postInstall
> +  '';

```suggestion
  installFlags = [ "PREFIX=$(out)" ];
```
