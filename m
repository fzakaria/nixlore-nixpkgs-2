From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: init at 1.1.1
Date: Sat, 26 Dec 2020 19:56:48 +0000
Message-ID: <107652.rc549025883@nixpkgs.nixlore.dev>
In-Reply-To: <107652.patch.cb086e1e17c9@nixpkgs.nixlore.dev>
References: <107652@nixpkgs.nixlore.dev> <107652.patch.cb086e1e17c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107652#discussion_r549025883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathics/default.nix b/pkgs/applications/science/math/mathics/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    meta = {
> +      broken = false;
> +
> +      description = "A free, light-weight alternative to Mathematica";
> +      homepage = https://mathics.github.io/;
> +      license = lib.licenses.gpl3Only;
> +      maintainers = [ lib.maintainers.suhr ];
> +    };

```suggestion
    meta = with stdenv.lib; {
      description = "A free, light-weight alternative to Mathematica";
      homepage = https://mathics.github.io/;
      license = licenses.gpl3Only;
      maintainers = with maintainers; [ suhr ];
    };
```
