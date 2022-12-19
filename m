From: "felixzieger" <felixzieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parallel: 20220322 -> 20221122
Date: Mon, 19 Dec 2022 12:59:49 +0000
Message-ID: <206262.c1357627735@nixpkgs.nixlore.dev>
In-Reply-To: <206262@nixpkgs.nixlore.dev>
References: <206262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206262#issuecomment-1357627735
X-GitHub-Login: felixzieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seems to be an error in sandbox builds due to /usr/bin/env
> 
> Perhaps something like:
> 
> ```
> diff --git a/pkgs/tools/misc/parallel/default.nix b/pkgs/tools/misc/parallel/default.nix
> index 9e4af6c7498..72186c7aa87 100644
> --- a/pkgs/tools/misc/parallel/default.nix
> +++ b/pkgs/tools/misc/parallel/default.nix
> @@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ perl procps ];
>  
> +  preInstall = ''
> +    patchShebangs ./src/parallel
> +  '';
> +
>    postInstall = ''
>      wrapProgram $out/bin/parallel \
>        --prefix PATH : "${lib.makeBinPath [ procps perl coreutils ]}"
> ```

Thanks for the suggestion! I only tested it with my darwin machine and without `sandbox=true`, so I am not sure if this fixed the sandbox errors.
