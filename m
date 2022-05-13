From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dump_syms: init at unstable-2022-05-05; buildMozillaMach: create buildsymbols
Date: Fri, 13 May 2022 19:29:41 +0000
Message-ID: <172710.rc872717821@nixpkgs.nixlore.dev>
In-Reply-To: <172710.patch.a179998a0609@nixpkgs.nixlore.dev>
References: <172710@nixpkgs.nixlore.dev> <172710.patch.a179998a0609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172710#discussion_r872717821
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -408,7 +419,13 @@ buildStdenv.mkDerivation ({
> [...]
>    doCheck = false;
>  
> +  # Generate build symbols once after the final build
> +  # https://firefox-source-docs.mozilla.org/crash-reporting/uploading_symbol.html
>    preInstall = ''
> +    ./mach buildsymbols
> +    mkdir -p $symbols/
> +    cp mozobj/dist/*.crashreporter-symbols.zip $symbols/

I don't particularly like putting it into `preInstall` but I want the build to create the symbols only after the second build phase in PGO builds where `postBuild` would be executed twice.
