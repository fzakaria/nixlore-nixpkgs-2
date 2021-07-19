From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsix: init at 1.7.4
Date: Mon, 19 Jul 2021 18:55:16 +0000
Message-ID: <130526.rc672550388@nixpkgs.nixlore.dev>
In-Reply-To: <130526.patch.174d8c0d3f04@nixpkgs.nixlore.dev>
References: <130526@nixpkgs.nixlore.dev> <130526.patch.174d8c0d3f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130526#discussion_r672550388
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/lsix/default.nix b/pkgs/tools/graphics/lsix/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    install -d $out/bin
> +    install lsix $out/bin
> +    wrapProgram $out/bin/lsix --prefix PATH : ${lib.makeBinPath [ imagemagick ] }
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  postFixup = ''
    wrapProgram $out/bin/lsix \
      --prefix PATH : ${lib.makeBinPath [ imagemagick ]}
  '';
 
```
