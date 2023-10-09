From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune-kind: init at 0.1.3
Date: Mon, 09 Oct 2023 19:36:32 +0000
Message-ID: <260020.rc1350728498@nixpkgs.nixlore.dev>
In-Reply-To: <260020.patch.fa9985b9daad@nixpkgs.nixlore.dev>
References: <260020@nixpkgs.nixlore.dev> <260020.patch.fa9985b9daad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260020#discussion_r1350728498
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fortune-kind/package.nix b/pkgs/by-name/fo/fortune-kind/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    cp -r $src/fortunes $out/fortunes;
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/fortune-kind \
> +      --prefix FORTUNE_DIR : "$out/fortunes"
> +  ''+ lib.optionalString fortuneAlias ''
> +    ln -s fortune $out/bin/fortune

```suggestion
    ln -s fortune-kind $out/bin/fortune
```
I assume you meant this?
