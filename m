From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foonathan-memory: init at 0.7-3
Date: Fri, 02 Feb 2024 08:36:17 +0000
Message-ID: <254526.rc1475731030@nixpkgs.nixlore.dev>
In-Reply-To: <254526.patch.c5b2dd9e8d2e@nixpkgs.nixlore.dev>
References: <254526@nixpkgs.nixlore.dev> <254526.patch.c5b2dd9e8d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254526#discussion_r1475731030
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foonathan-memory/package.nix b/pkgs/by-name/fo/foonathan-memory/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  # fix a circular dependency between "out" and "dev" outputs
> +  postInstall = ''
> +    mkdir -p $dev/lib
> +    mv $out/lib/foonathan_memory $dev/lib/
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/foonathan/memory";

```suggestion
    homepage = "https://github.com/foonathan/memory";
    changelog = "https://github.com/foonathan/memory/releases/tag/${finalAttrs.src.rev}";
```
