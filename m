From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blisp: unstable-2023-06-03 -> 0.0.4
Date: Sun, 10 Sep 2023 09:36:01 +0000
Message-ID: <254311.rc1320735055@nixpkgs.nixlore.dev>
In-Reply-To: <254311.patch.110bc355ec2a@nixpkgs.nixlore.dev>
References: <254311@nixpkgs.nixlore.dev> <254311.patch.110bc355ec2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254311#discussion_r1320735055
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/blisp/default.nix b/pkgs/development/embedded/blisp/default.nix
> @@ -31,12 +36,16 @@ stdenv.mkDerivation {
>      "-DBLISP_USE_SYSTEM_LIBRARIES=ON"
>    ];
>  
> +  passthru.tests.version = testers.testVersion {
> +    package = blisp;

If you use the finalAttrs pattern for stdenv you dont need to use the package name variable.

See this for an example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/tilemaker/default.nix#L36
