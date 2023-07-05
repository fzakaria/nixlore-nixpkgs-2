From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 18:57:00 +0000
Message-ID: <241741.rc1253507327@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1253504431@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1253504431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1253507327
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +      runHook postCheck
> +    '' else
> +      checkPhase;
> +
> +  installPhase =
> +    if (installPhase == null) then ''
> +      runHook preInstall
> +      zig build --prefix $out install

Okay, I saw this in a zig package build in nixpkgs. But I didn't know if it was specific to that package or not.
