From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-cli: init at 1.9
Date: Sun, 27 Mar 2022 13:35:39 +0000
Message-ID: <163384.rc835908755@nixpkgs.nixlore.dev>
In-Reply-To: <163384.patch.dae89279bb21@nixpkgs.nixlore.dev>
References: <163384@nixpkgs.nixlore.dev> <163384.patch.dae89279bb21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163384#discussion_r835908755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 {,$out/bin/}ani-cli
> +
> +    wrapProgram $out/bin/ani-cli \
> +      --prefix PATH : ${
> +        lib.makeBinPath [ gnugrep gnused curl openssl mpv aria2 ]
> +      }

```suggestion
      --prefix PATH : ${lib.makeBinPath [ gnugrep gnused curl openssl mpv aria2 ]}
```
