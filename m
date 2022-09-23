From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux: init at 0.15.0
Date: Fri, 23 Sep 2022 13:57:52 +0000
Message-ID: <192616.rc978702622@nixpkgs.nixlore.dev>
In-Reply-To: <192616.patch.4bdd6b834d7a@nixpkgs.nixlore.dev>
References: <192616@nixpkgs.nixlore.dev> <192616.patch.4bdd6b834d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192616#discussion_r978702622
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/lux/default.nix b/pkgs/tools/video/lux/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook preBuild
> +    go build "''${buildFlagsArray[@]}" -o lux
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    install -Dm755 lux -t $out/bin
> +  '';

```suggestion
  ldflags = [ "-s" "-w" ];
```
