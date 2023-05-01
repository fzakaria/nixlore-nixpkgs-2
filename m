From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Mon, 01 May 2023 16:29:44 +0000
Message-ID: <226830.rc1181699976@nixpkgs.nixlore.dev>
In-Reply-To: <226830.rc1173658165@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev> <226830.rc1173658165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#discussion_r1181699976
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alice-lg/default.nix b/pkgs/servers/alice-lg/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    };
> +
> +    nativeBuildInputs = [ nodejs yarn git ];
> +    configurePhase = ''
> +      runHook preConfigure
> +
> +      # Yarn and bundler wants a real home directory to write cache, config, etc to
> +      export HOME=$NIX_BUILD_TOP/fake_home

I used the gitlab definition as inspiration, that does it like this. I can change it if you want me to.
```
pkgs/applications/version-management/gitlab/default.nix
94:      export HOME=$NIX_BUILD_TOP/fake_home
```
