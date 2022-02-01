From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phinger-cursors: init at 1.1
Date: Tue, 01 Feb 2022 02:41:37 +0000
Message-ID: <156943.rc796227858@nixpkgs.nixlore.dev>
In-Reply-To: <156943.patch.91d26f50dcb3@nixpkgs.nixlore.dev>
References: <156943@nixpkgs.nixlore.dev> <156943.patch.91d26f50dcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156943#discussion_r796227858
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/phinger-cursors/default.nix b/pkgs/data/icons/phinger-cursors/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    mkdir -p $out/share/icons
> +    cp -r phinger-cursors $out/share/icons
> +    cp -r phinger-cursors-light $out/share/icons
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/share/icons
    cp -r phinger-cursors $out/share/icons
    cp -r phinger-cursors-light $out/share/icons
    
    runHook postInstall
  '';
```
