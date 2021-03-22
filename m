From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaycwd: init at 0.0.1
Date: Mon, 22 Mar 2021 20:00:25 +0000
Message-ID: <117176.rc599034572@nixpkgs.nixlore.dev>
In-Reply-To: <117176.patch.ed94d899672e@nixpkgs.nixlore.dev>
References: <117176@nixpkgs.nixlore.dev> <117176.patch.ed94d899672e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117176#discussion_r599034572
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swaycwd/default.nix b/pkgs/tools/wayland/swaycwd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    buildPhase = ''
> +        export HOME=$TMPDIR
> +        nim c --opt:speed -d:release swaycwd.nim
> +    '';
> +
> +    installPhase = ''
> +        mkdir -p $out/bin
> +        cp swaycwd $out/bin

```suggestion
      runHook preInstall
      install -D -m555 -t $out/bin swaycwd
      runHook postInstall
```
