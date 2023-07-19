From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-backdate: init at 2023-07-19
Date: Wed, 19 Jul 2023 15:00:46 +0000
Message-ID: <244333.rc1268207555@nixpkgs.nixlore.dev>
In-Reply-To: <244333.patch.6ffb2cbeabbc@nixpkgs.nixlore.dev>
References: <244333@nixpkgs.nixlore.dev> <244333.patch.6ffb2cbeabbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244333#discussion_r1268207555
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-backdate/default.nix b/pkgs/applications/version-management/git-backdate/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp git-backdate $out/bin/
> +    patchShebangs $out/bin
> +    chmod +x $out/bin/git-backdate
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm555 git-backdate -t $out/bin
    runHook postInstall
  '';
```
