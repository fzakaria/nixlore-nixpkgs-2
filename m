From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Mon, 13 Mar 2023 19:05:43 +0000
Message-ID: <218450.rc1134498069@nixpkgs.nixlore.dev>
In-Reply-To: <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1134498069
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = rec {
> +    description = "Runtime Executor (asdf rust clone)";
> +    homepage = "https://github.com/jdxcode/rtx";
> +    changelog = "${homepage}/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ konradmalik ];
> +    mainProgram = "rtx";

The explicit `mainProgram` is not necessary anymore since it matches the package name, and according to the review guidelines:

> Platforms should be set (or the package will not get binary substitutes). 

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages

```suggestion
    platforms = platforms.linux ++ platforms.darwin;
```
