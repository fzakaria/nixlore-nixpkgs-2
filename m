From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslink: fix darwin build
Date: Mon, 12 Apr 2021 13:53:27 +0000
Message-ID: <119228.rc611649125@nixpkgs.nixlore.dev>
In-Reply-To: <119228.rc611648410@nixpkgs.nixlore.dev>
References: <119228@nixpkgs.nixlore.dev> <119228.rc611648410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119228#discussion_r611649125
X-GitHub-Login: mkg20001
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

it checks OS != Linux -> .exe, so this is not required there
