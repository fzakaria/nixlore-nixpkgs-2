From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: init at 2.3.2
Date: Wed, 10 Nov 2021 16:18:53 +0000
Message-ID: <142697.rc746753775@nixpkgs.nixlore.dev>
In-Reply-To: <142697.patch.ac512df2b654@nixpkgs.nixlore.dev>
References: <142697@nixpkgs.nixlore.dev> <142697.patch.ac512df2b654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142697#discussion_r746753775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/morgen/default.nix b/pkgs/applications/office/morgen/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace $out/share/applications/morgen.desktop \
> +      --replace '/opt/Morgen' $out/bin
> +
> +    makeWrapper ${electron}/bin/electron \
> +      $out/bin/morgen \

```suggestion
    makeWrapper ${electron}/bin/electron $out/bin/morgen \
```
