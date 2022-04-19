From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Tue, 19 Apr 2022 09:01:33 +0000
Message-ID: <163477.rc852786148@nixpkgs.nixlore.dev>
In-Reply-To: <163477.rc838698133@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.rc838698133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r852786148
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

I've trimmed this down to just the makeflags part + enableParallelBuilding

I could drop `enableParallelBuilding` and just hardcode the `-j` and `-l` flags but I think this is fine
