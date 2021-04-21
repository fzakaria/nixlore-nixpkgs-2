From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: 2.5.0 -> 2.6.0
Date: Wed, 21 Apr 2021 22:07:25 +0000
Message-ID: <120108.rc617920352@nixpkgs.nixlore.dev>
In-Reply-To: <120108.patch.b07b0deed543@nixpkgs.nixlore.dev>
References: <120108@nixpkgs.nixlore.dev> <120108.patch.b07b0deed543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120108#discussion_r617920352
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nixpkgs-review/default.nix b/pkgs/tools/package-management/nixpkgs-review/default.nix
> @@ -7,19 +7,21 @@
> [...]
> +    sha256 = "sha256-096oSvc9DidURGKE0FNEBOQz82+RGg6aJo8o9HhaSp0=";
>    };
>  
>    makeWrapperArgs = [
>      "--prefix" "PATH" ":" (lib.makeBinPath [ nixFlakes git ])
>    ];
>  
> +  checkInputs = [ python3.pkgs.pytest nixFlakes git ];

You cannot run tests inside nix sandbox actually anymore. This should just disable tests.
