From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaiscr: init at unstable-2020-10-21
Date: Sun, 04 Dec 2022 09:46:10 +0000
Message-ID: <204375.rc1038939636@nixpkgs.nixlore.dev>
In-Reply-To: <204375.patch.d6d9bac41724@nixpkgs.nixlore.dev>
References: <204375@nixpkgs.nixlore.dev> <204375.patch.d6d9bac41724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204375#discussion_r1038939636
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kaiscr/default.nix b/pkgs/applications/video/kaiscr/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    gtk3
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp kailive.py $out/bin/kailive
> +    cp kaiscr.py $out/bin/kaiscr
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm755 kailive.py $out/bin/kailive
    install -Dm755 kaiscr.py $out/bin/kaiscr
    runHook postInstall
  '';
```

Also, I'm not sure that this will generate a proper wrapping around these scripts.
