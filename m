From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tart: init at 0.32.1
Date: Wed, 17 Aug 2022 19:22:28 +0000
Message-ID: <172380.rc948328563@nixpkgs.nixlore.dev>
In-Reply-To: <172380.patch.3350c87b999b@nixpkgs.nixlore.dev>
References: <172380@nixpkgs.nixlore.dev> <172380.patch.3350c87b999b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172380#discussion_r948328563
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/tart/default.nix b/pkgs/tools/virtualization/tart/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    tar xvf $src -C source/
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -Dm755 source/tart -t $out/bin

```suggestion
    install -Dm755 tart -t $out/bin
```

`install -D` will create the target directory.
