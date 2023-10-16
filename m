From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adaptivemm: init at unstable-20230116
Date: Mon, 16 Oct 2023 22:56:32 +0000
Message-ID: <225782.rc1361340302@nixpkgs.nixlore.dev>
In-Reply-To: <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
References: <225782@nixpkgs.nixlore.dev> <225782.patch.6c3d98dd0e1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225782#discussion_r1361340302
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adaptivemm/default.nix b/pkgs/os-specific/linux/adaptivemm/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  CFLAGS = "-I. -Wall -O2";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/etc/sysconfig $out/share/man/man8
> +    cp adaptivemmd $out/bin/
> +    cp $src/adaptivemmd.cfg $out/etc/sysconfig/adaptivemmd
> +    cp $src/adaptivemmd.8 $out/share/man/man8/
> +  '';

```suggestion

  nativeBuildInputs = [ installShellFiles ];

  installPhase = ''
    runHook preInstall
  
    install -Dm555 adaptivemmd $out/bin/adaptivemmd
    install -Dm444 adaptivemmd.cfg $out/etc/sysconfig/adaptivemmd
    installManPage adaptivemmd.8
    
    runHook postInstall
  '';
```
