From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2
Date: Mon, 13 Feb 2023 17:50:15 +0000
Message-ID: <216145.rc1104833236@nixpkgs.nixlore.dev>
In-Reply-To: <216145.rc1104803294@nixpkgs.nixlore.dev>
References: <216145@nixpkgs.nixlore.dev> <216145.rc1104803294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216145#discussion_r1104833236
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  meta = {
> +    description = "Freeware version of the world's smartest and most feature-full disassembler";
> +    homepage = "https://hex-rays.com/ida-free/";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ lourkeur ];
> +    platforms = [ "x86_64-linux" ];

platforms = builtins.attrNames srcs;
