From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Mon, 13 Mar 2023 18:56:12 +0000
Message-ID: <218450.rc1134489169@nixpkgs.nixlore.dev>
In-Reply-To: <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1134489169
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postInstall = ''
> +    installManPage ./man/man1/rtx.1
> +    installShellCompletion \
> +      ./completions/rtx.{bash,fish} \
> +      --zsh ./completions/_rtx
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

```suggestion
```

The update bot should be able to handle Rust packages with `fetchFromGitHub`, for example this one just works: [`7f7205b`/pkgs/tools/system/automatic-timezoned/default.nix](https://github.com/NixOS/nixpkgs/blob/7f7205b832a7a4fc7c8fbba0df142681b07408df/pkgs/tools/system/automatic-timezoned/default.nix)

Or am I missing something?
