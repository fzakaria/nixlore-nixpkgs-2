From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Thu, 31 Mar 2022 15:42:06 +0000
Message-ID: <163477.rc839760310@nixpkgs.nixlore.dev>
In-Reply-To: <163477.rc838698133@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.rc838698133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r839760310
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +      $makeFlags "''${makeFlagsArray[@]}"
> +      $buildFlags "''${buildFlagsArray[@]}"
> +    )
> +    echoCmd 'build flags' "''${flagsArray[@]}"
> +    make "''${flagsArray[@]}"
> +
> +    runHook postBuild
> +  '';

well it's a `buildGoModule` so it doesn't call `make` itself. What in particular are you suggesting
