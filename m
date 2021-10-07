From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hilbish: fix paths
Date: Thu, 07 Oct 2021 20:49:34 +0000
Message-ID: <140817.rc724523377@nixpkgs.nixlore.dev>
In-Reply-To: <140817.patch.5ed4736b2733@nixpkgs.nixlore.dev>
References: <140817@nixpkgs.nixlore.dev> <140817.patch.5ed4736b2733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140817#discussion_r724523377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/hilbish/default.nix b/pkgs/shells/hilbish/default.nix
> @@ -8,13 +8,30 @@ buildGoModule rec {
> [...]
> +
> +  postInstall = ''
> +      mkdir -p "$out/share/hilbish"
> +
> +      cp .hilbishrc.lua $out/share/hilbish/
> +      cp -r libs -t $out/share/hilbish/
> +      cp preload.lua $out/share/hilbish/
> +    '';

```suggestion
  postInstall = ''
    mkdir -p "$out/share/hilbish"

    cp .hilbishrc.lua $out/share/hilbish/
    cp -r libs -t $out/share/hilbish/
    cp preload.lua $out/share/hilbish/
  '';
```
