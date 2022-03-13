From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-cli: init at 1.9
Date: Sun, 13 Mar 2022 11:59:23 +0000
Message-ID: <163384.rc825437219@nixpkgs.nixlore.dev>
In-Reply-To: <163384.patch.dae89279bb21@nixpkgs.nixlore.dev>
References: <163384@nixpkgs.nixlore.dev> <163384.patch.dae89279bb21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163384#discussion_r825437219
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p $out/bin
> +    cp ani-cli $out/bin
> +
> +    wrapProgram $out/bin/ani-cli \
> +      --prefix PATH : ${
> +        lib.makeBinPath [ gnugrep gnused curl openssl mpv aria2 ]
> +      }
> +  '';

```suggestion
    runHook postInstall
  '';
```
