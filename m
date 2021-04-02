From: "thyol" <thyol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonmail-bridge: 1.5.0 -> 1.6.9
Date: Fri, 02 Apr 2021 12:38:27 +0000
Message-ID: <117814.rc606217928@nixpkgs.nixlore.dev>
In-Reply-To: <117814.rc602797309@nixpkgs.nixlore.dev>
References: <117814@nixpkgs.nixlore.dev> <117814.rc602797309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117814#discussion_r606217928
X-GitHub-Login: thyol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -2,34 +2,43 @@
> [...]
>    buildPhase = ''
> +    runHook preBuild
> +
> +    patchShebangs ./utils/
>      make BUILD_TIME= build-nogui
> +
> +    runHook postBuild
>    '';

Done, thank you for your feedback.
