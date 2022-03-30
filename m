From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Wed, 30 Mar 2022 15:43:29 +0000
Message-ID: <163477.rc838698133@nixpkgs.nixlore.dev>
In-Reply-To: <163477.patch.e2917e019bd8@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.patch.e2917e019bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r838698133
X-GitHub-Login: SuperSandro2000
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

Can't we use makeFlags and preBuild?
