From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at 0.19.2
Date: Wed, 30 Mar 2022 01:20:39 +0000
Message-ID: <166081.rc838030175@nixpkgs.nixlore.dev>
In-Reply-To: <166081.patch.e02aaed085e0@nixpkgs.nixlore.dev>
References: <166081@nixpkgs.nixlore.dev> <166081.patch.e02aaed085e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166081#discussion_r838030175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    else
> +      throw "Unsupported platform ${stdenv.hostPlatform.system}";
> +
> +  buildPhase =
> +    ''
> +      make -C $name/xash3d
> +      make -C $name/hlsdk
> +    '';

```suggestion
  buildPhase = ''
    make -C $name/xash3d $makeFlags
    make -C $name/hlsdk $makeFlags
  '';
```
