From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glow: install shell completions
Date: Mon, 25 Sep 2023 18:48:19 +0000
Message-ID: <257282.rc1336269935@nixpkgs.nixlore.dev>
In-Reply-To: <257282.rc1336268248@nixpkgs.nixlore.dev>
References: <257282@nixpkgs.nixlore.dev> <257282.rc1336268248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257282#discussion_r1336269935
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/glow/default.nix b/pkgs/applications/editors/glow/default.nix
> @@ -19,6 +20,14 @@ buildGoModule rec {
>  
>    ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

I think this is supposed to prevent cross-compilation to break. Maybe it was added after the testing the build?
