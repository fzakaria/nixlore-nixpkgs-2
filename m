From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Thu, 11 May 2023 19:55:44 +0000
Message-ID: <218450.rc1191628566@nixpkgs.nixlore.dev>
In-Reply-To: <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1191628566
X-GitHub-Login: vamega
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

The changed from @maxbrunet doesn't quite work, since it's a recursive attrset. This fixes it.

```suggestion
    maintainers = with lib.maintainers; [ konradmalik ];
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
