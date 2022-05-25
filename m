From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metamorphose2: 0.9.0 -> 0.10.0 & revert drop
Date: Wed, 25 May 2022 18:49:45 +0000
Message-ID: <174560.rc882007416@nixpkgs.nixlore.dev>
In-Reply-To: <174560.patch.4a0a6218a525@nixpkgs.nixlore.dev>
References: <174560@nixpkgs.nixlore.dev> <174560.patch.4a0a6218a525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174560#discussion_r882007416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/metamorphose2/default.nix b/pkgs/applications/misc/metamorphose2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace messages/Makefile \
> +      --replace "\$(shell which msgfmt)" "${gettext}/bin/msgfmt"
> +  '';
> +
> +  postInstall = ''
> +    rm $out/bin/metamorphose2
> +    makeWrapper ${python3}/bin/python $out/bin/metamorphose2 \

```suggestion
    makeWrapper ${python3.interpreter} $out/bin/metamorphose2 \
```
