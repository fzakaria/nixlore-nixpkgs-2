From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: init at 2.2.8
Date: Mon, 05 Apr 2021 22:25:02 +0000
Message-ID: <105087.rc607369121@nixpkgs.nixlore.dev>
In-Reply-To: <105087.patch.9254c6811ec5@nixpkgs.nixlore.dev>
References: <105087@nixpkgs.nixlore.dev> <105087.patch.9254c6811ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105087#discussion_r607369121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  preConfigure = ''
> +    ${p7zip}/bin/7z x ${assets} -o"/build/source/assets" -aos
> +    ${p7zip}/bin/7z x ${assets_optional} -o"/build/source/assets" -aos
> +  '';
> +
> +  preFixup = ''
> +    mkdir $out/bin
> +    ln -s $out/lsdlsrb2 $out/bin/srb2

```suggestion
  postInstall = ''
    mkdir $out/bin
    mv $out/lsdlsrb2 $out/bin/srb2
```
