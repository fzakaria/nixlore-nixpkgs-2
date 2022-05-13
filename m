From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sptlrx: add updateScript
Date: Fri, 13 May 2022 15:54:33 +0000
Message-ID: <172881.rc872552587@nixpkgs.nixlore.dev>
In-Reply-To: <172881.rc872550606@nixpkgs.nixlore.dev>
References: <172881@nixpkgs.nixlore.dev> <172881.rc872550606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172881#discussion_r872552587
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sptlrx/default.nix b/pkgs/applications/audio/sptlrx/default.nix
> @@ -15,10 +15,13 @@ buildGoModule rec {
> [...]
>    ldflags = [ "-s" "-w" ];
>  
> -  passthru.tests.version = testers.testVersion {
> -    package = sptlrx;
> -    # TODO Wrong version in `0.2.0`. Has been fixed upstream.
> -    version = "v0.1.0";
> +  passthru = {
> +    updateScript = gitUpdater { inherit pname version; };

Oh, good point. I'll have a look how other GoModules handle this.
