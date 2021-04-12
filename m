From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslink: fix darwin build
Date: Mon, 12 Apr 2021 13:52:13 +0000
Message-ID: <119228.rc611648095@nixpkgs.nixlore.dev>
In-Reply-To: <119228.patch.381f4a97f492@nixpkgs.nixlore.dev>
References: <119228@nixpkgs.nixlore.dev> <119228.patch.381f4a97f492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119228#discussion_r611648095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mslink/default.nix b/pkgs/tools/misc/mslink/default.nix
> @@ -17,6 +17,9 @@ stdenv.mkDerivation rec {
>    '';
>  
>    installPhase = ''
> +    if [[ "$(uname)" == "Darwin" ]]; then
> +      mv mslink.exe mslink
> +    fi
>      install -D mslink $out/bin/mslink
>    '';

Can you update the homepage to ``https://www.mamachine.org/mslink/index.en.html``.
