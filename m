From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Init Treedome Package
Date: Sun, 03 Sep 2023 08:25:33 +0000
Message-ID: <253047.rc1314174422@nixpkgs.nixlore.dev>
In-Reply-To: <253047@nixpkgs.nixlore.dev>
References: <253047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253047#discussion_r1314174422
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/treedome/default.nix b/pkgs/applications/misc/treedome/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    runHook preBuild
> +
> +    cargo tauri build
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''

This needs `runHook preInstall` and `runHook postInstall`.
