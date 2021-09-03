From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktile: init at 0.0.10
Date: Fri, 03 Sep 2021 13:50:53 +0000
Message-ID: <136326.rc701907817@nixpkgs.nixlore.dev>
In-Reply-To: <136326.patch.dead56b7f1d9@nixpkgs.nixlore.dev>
References: <136326@nixpkgs.nixlore.dev> <136326.patch.dead56b7f1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136326#discussion_r701907817
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  makeFlags = [ "HOME=$TMP" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mv darktile $out/bin

```suggestion
    install -Dm755 darktile -t $out/bin
```
