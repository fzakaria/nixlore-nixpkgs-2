From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stag-audio-tagger: init at 1.0.0
Date: Sat, 23 Sep 2023 17:36:15 +0000
Message-ID: <251863.rc1335047155@nixpkgs.nixlore.dev>
In-Reply-To: <251863.patch.9bbe79289da7@nixpkgs.nixlore.dev>
References: <251863@nixpkgs.nixlore.dev> <251863.patch.9bbe79289da7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251863#discussion_r1335047155
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/stag/default.nix b/pkgs/applications/audio/stag/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    taglib
> +    zlib
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    mv stag $out/bin/stag

```suggestion
    install -Dm755 stag -t $out/bin
```
