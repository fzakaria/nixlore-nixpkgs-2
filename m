From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: include autoPatchelfHook only on Linux
Date: Fri, 27 May 2022 15:44:56 +0000
Message-ID: <173376.rc883735368@nixpkgs.nixlore.dev>
In-Reply-To: <173376.patch.b0663a3dc326@nixpkgs.nixlore.dev>
References: <173376@nixpkgs.nixlore.dev> <173376.patch.b0663a3dc326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173376#discussion_r883735368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/cmake.nix b/pkgs/development/mobile/androidenv/cmake.nix
> @@ -2,7 +2,7 @@
>  
>  deployAndroidPackage {
>    inherit package os;
> -  nativeBuildInputs = [ autoPatchelfHook ];
> +  nativeBuildInputs = lib.optionals pkgs.stdenv.isLinux [ autoPatchelfHook ];

Please use stdenv from inputs
