From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream: fix cross compilation, set strictDeps
Date: Thu, 30 Mar 2023 19:28:19 +0000
Message-ID: <223906.rc1153702784@nixpkgs.nixlore.dev>
In-Reply-To: <223906.patch.d8cde8d6ba4b@nixpkgs.nixlore.dev>
References: <223906@nixpkgs.nixlore.dev> <223906.patch.d8cde8d6ba4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223906#discussion_r1153702784
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
> @@ -49,6 +50,12 @@ stdenv.mkDerivation rec {
>      ./installed-tests-path.patch
>    ];
>  
> +  strictDeps = true;
> +
> +  depsBuildBuild = [
> +    pkg-config
> +  ];

Is this really needed here? (And since `pkg-config` doesn't prefix/suffix executables by target, wouldn't this shadow the `pkg-config` in `PATH` from `nativeBuildInputs`, since it's in both?)

I can build `pkgsCross.riscv64.appstream` just fine with `depsBuildBuild` removed on x86_64-linux and I'm not sure it should theoretically be here either given pkg-config doesn't have a concept of targets like compilers do

But I may also just be misunderstanding since my cross knowledge is admittedly quite limited still. Thoughts?
