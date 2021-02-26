From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juno-theme: init at 0.0.1
Date: Fri, 26 Feb 2021 09:52:37 +0000
Message-ID: <114437.rc583516027@nixpkgs.nixlore.dev>
In-Reply-To: <114437.patch.77144c76cc50@nixpkgs.nixlore.dev>
References: <114437@nixpkgs.nixlore.dev> <114437.patch.77144c76cc50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114437#discussion_r583516027
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/juno/default.nix b/pkgs/data/themes/juno/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  sourceRoot = ".";
> +
> +  propagatedUserEnvPkgs = [ pkgs.gtk-engine-murrine ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/themes
> +    cp -a Juno* $out/share/themes
> +    rm $out/share/themes/*/{LICENSE,README.md}

```suggestion
    rm $out/share/themes/*/{LICENSE,README.md}
    runHook postInstall
```
