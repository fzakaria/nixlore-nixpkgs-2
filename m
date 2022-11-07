From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Mon, 07 Nov 2022 11:44:41 +0000
Message-ID: <189977.rc1015324659@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014365695@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014365695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1015324659
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -24,16 +15,45 @@ let
> [...]
>        mkdir $out
>        cp -r System usr $out/
>      '';
> +  };
>  
> -    passthru = {
> -      inherit version;
> +  CLTools_Executables = mkSusDerivation {

Do the command-line tools need to stay in sync with the SDK? I'm not sure they shouldn't be an independent expression.
