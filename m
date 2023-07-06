From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 22:26:22 +0000
Message-ID: <241741.rc1254983870@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1254980290@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1254980290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254983870
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/zig/build-zig-package/default.nix b/pkgs/build-support/zig/build-zig-package/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    runHook preCheck
> +    zig build test
> +    runHook postCheck
> +  '';
> +
> +  installPhase = attrs.installPhase or ''
> +    runHook preInstall
> +    zig build $zigBuildFlags --prefix $out install

how would I use it, cause I am trying to package river. it has some special flags
