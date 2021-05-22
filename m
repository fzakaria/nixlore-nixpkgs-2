From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: add shell completion, xhs symlink
Date: Sat, 22 May 2021 15:49:42 +0000
Message-ID: <123738.rc637419205@nixpkgs.nixlore.dev>
In-Reply-To: <123738.patch.0fdad731cb78@nixpkgs.nixlore.dev>
References: <123738@nixpkgs.nixlore.dev> <123738.patch.0fdad731cb78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123738#discussion_r637419205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xh/default.nix b/pkgs/tools/networking/xh/default.nix
> @@ -1,38 +1,44 @@
> [...]
>    buildInputs = if stdenv.isDarwin then [ Security libiconv ] else [ openssl ];
>  
>    # Get openssl-sys to use pkg-config
>    OPENSSL_NO_VENDOR = 1;
>  
> -  checkFlagsArray = [ "--skip=basic_options" ];
> +  postInstall = ''
> +    installShellCompletion completions/xh.{bash,fish} --zsh completions/_xh

```suggestion
    installShellCompletion --cmd xh \
      --bash completions/xh.bash \
      --fish completions/xh.fish \
      --zsh completions/_xh
```
