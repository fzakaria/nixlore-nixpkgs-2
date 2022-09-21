From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ihp-new: init at 0.20.0
Date: Wed, 21 Sep 2022 13:55:10 +0000
Message-ID: <189561.rc976542537@nixpkgs.nixlore.dev>
In-Reply-To: <189561.patch.da8579121945@nixpkgs.nixlore.dev>
References: <189561@nixpkgs.nixlore.dev> <189561.patch.da8579121945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189561#discussion_r976542537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/ihp-new/default.nix b/pkgs/development/web/ihp-new/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  dontConfigure = true;
> +  sourceRoot = "source/ProjectGenerator";
> +  buildInputs = [ git makeWrapper ];
> +  installPhase = ''
> +    mkdir -p $out/bin;
> +    cp bin/ihp-new $out;
> +    makeWrapper $out/ihp-new $out/bin/ihp-new --prefix PATH ":" "${git}/bin";

```suggestion
    install -dm755 bin/ihp-new -t $out/bin
    wrapProgram $out/ihp-new \
      --suffix PATH ":" "${lib.makeBinPath [ git ]}";
```
