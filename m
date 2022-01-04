From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix aarch64-darwin build
Date: Tue, 04 Jan 2022 08:36:04 +0000
Message-ID: <153450.rc777904025@nixpkgs.nixlore.dev>
In-Reply-To: <153450.patch.2e84cfd241dd@nixpkgs.nixlore.dev>
References: <153450@nixpkgs.nixlore.dev> <153450.patch.2e84cfd241dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153450#discussion_r777904025
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -72,6 +72,10 @@ buildPythonApplication rec {
>    # Causes build failure due to warning
>    hardeningDisable = lib.optional stdenv.cc.isClang "strictoverflow";
>  
> +  preBuild = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11" && stdenv.isDarwin) ''
> +    MACOSX_DEPLOYMENT_TARGET=10.16

Does this has any effect? You are not using `export` here so it would be only accessible to bash but no child processes.
