From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] try: init at 0.1.0
Date: Sun, 25 Jun 2023 12:41:23 +0000
Message-ID: <239665.rc1241161007@nixpkgs.nixlore.dev>
In-Reply-To: <239665.patch.8d089b409870@nixpkgs.nixlore.dev>
References: <239665@nixpkgs.nixlore.dev> <239665.patch.8d089b409870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239665#discussion_r1241161007
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/try/default.nix b/pkgs/tools/admin/try/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = "b2df6b650cb2b589515631748761e9910a07c343";
> +    hash = "sha256-oSc2j8nUfNR8KM8BCCGwtLVeIdFA00FNlffCMt9bfYo=";
> +  };
> +  nativeBuildInputs = [ makeWrapper ];
> +  installPhase = ''
> +    install -Dt $out/bin try
> +    wrapProgram $out/bin/try --prefix PATH : ${lib.makeBinPath [ fuse-overlayfs util-linux ]}

```suggestion
    runHook preInstall

    install -Dt $out/bin try
    wrapProgram $out/bin/try --prefix PATH : ${lib.makeBinPath [ fuse-overlayfs util-linux ]}

    runHook postInstall
```
