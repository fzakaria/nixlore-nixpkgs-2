From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2.230124
Date: Thu, 23 Feb 2023 16:01:30 +0000
Message-ID: <217753.rc1115910496@nixpkgs.nixlore.dev>
In-Reply-To: <217753.patch.dc39c67665c0@nixpkgs.nixlore.dev>
References: <217753@nixpkgs.nixlore.dev> <217753.patch.dc39c67665c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217753#discussion_r1115910496
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    description = "Freeware version of the world's smartest and most feature-full disassembler";
> +    homepage = "https://hex-rays.com/ida-free/";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ lourkeur ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "ida64";
> +  };

```suggestion
  meta = with lib; {
    description = "Freeware version of the world's smartest and most feature-full disassembler";
    homepage = "https://hex-rays.com/ida-free/";
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
    license = licenses.unfree;
    maintainers = with maintainers; [ lourkeur ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "ida64";
  };
```
