From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solo2-cli: install udev file
Date: Thu, 17 Feb 2022 01:18:40 +0000
Message-ID: <160379.rc808588816@nixpkgs.nixlore.dev>
In-Reply-To: <160379.rc808565162@nixpkgs.nixlore.dev>
References: <160379@nixpkgs.nixlore.dev> <160379.rc808565162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160379#discussion_r808588816
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/solo2-cli/default.nix b/pkgs/tools/security/solo2-cli/default.nix
> @@ -32,6 +32,8 @@ rustPlatform.buildRustPackage rec {
>      ++ lib.optionals stdenv.isDarwin [ PCSC IOKit CoreFoundation AppKit ];
>  
>    postInstall = ''
> +    mkdir -p $out/lib/udev/rules.d
> +    cp 70-solo2.rules $out/lib/udev/rules.d/

Done, thanks!
