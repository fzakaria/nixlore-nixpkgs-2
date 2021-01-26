From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.6.0 -> 3.8.0
Date: Tue, 26 Jan 2021 21:45:01 +0000
Message-ID: <110652.rc564854585@nixpkgs.nixlore.dev>
In-Reply-To: <110652.rc564668238@nixpkgs.nixlore.dev>
References: <110652@nixpkgs.nixlore.dev> <110652.rc564668238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110652#discussion_r564854585
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -129,6 +130,9 @@ in stdenv.mkDerivation rec {
>    '';
>  
>    configurePhase = ''
> +    # run yarn offline by default
> +    echo '--install.offline true' >> .yarnrc

As far as I can tell, this flag is only available in `.yarnrc`, not in the config -- I tried using `yarn config set` instead, but it seemed to have no effect.
