From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curv: init at 0.5
Date: Wed, 08 Feb 2023 02:37:52 +0000
Message-ID: <215119.rc1099583918@nixpkgs.nixlore.dev>
In-Reply-To: <215119.patch.96c0ecaed56b@nixpkgs.nixlore.dev>
References: <215119@nixpkgs.nixlore.dev> <215119.patch.96c0ecaed56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215119#discussion_r1099583918
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/curv/default.nix b/pkgs/applications/graphics/curv/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    xorg.libXi
> +    xorg.libXext
> +  ];
> +
> +  # This test does not use the GPU
> +  checkPhase = ''
> +    test "$($out/bin/curv -x 2 + 2)" -eq "4"
> +  '';

```suggestion
  checkPhase = ''
    runHook preCheck
    test "$($out/bin/curv -x 2 + 2)" -eq "4"
    runHook postCheck
  '';
```
