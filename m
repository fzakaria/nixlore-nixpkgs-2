From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buzztrax: init at unstable-2022-01-26
Date: Mon, 22 May 2023 07:48:41 +0000
Message-ID: <233364.rc1200097755@nixpkgs.nixlore.dev>
In-Reply-To: <233364.patch.1aded019cb53@nixpkgs.nixlore.dev>
References: <233364@nixpkgs.nixlore.dev> <233364.patch.1aded019cb53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233364#discussion_r1200097755
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/buzztrax/default.nix b/pkgs/applications/audio/buzztrax/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  postUnpack = ''
> +    touch $sourceRoot/AUTHORS
> +  '';
> +
> +  NIX_CFLAGS_COMPILE = [
> +    ## 'g_memdup' is deprecated: Use 'g_memdup2' instead
> +    "-Wno-error=deprecated-declarations"
> +  ];

```suggestion
  # 'g_memdup' is deprecated: Use 'g_memdup2' instead
  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
```
