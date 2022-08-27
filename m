From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-material-icons-gtk: init at unstable-2021-07-25
Date: Sat, 27 Aug 2022 13:44:20 +0000
Message-ID: <188402.rc956583926@nixpkgs.nixlore.dev>
In-Reply-To: <188402.patch.acbdc508a876@nixpkgs.nixlore.dev>
References: <188402@nixpkgs.nixlore.dev> <188402.patch.acbdc508a876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188402#discussion_r956583926
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-material-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-material-icons-gtk/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    gtk-engine-murrine
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/icons
> +    cp -r icons/Gruvbox-Material-Dark $out/share/icons
> +    gtk-update-icon-cache $out/share/icons/Gruvbox-Material-Dark
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
  
    mkdir -p $out/share/icons
    cp -r icons/Gruvbox-Material-Dark $out/share/icons
    gtk-update-icon-cache $out/share/icons/Gruvbox-Material-Dark
    
    runHook postInstall
  '';
```
