From: "hyphenrf" <hyphenrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmask-vpn: install the app's icon
Date: Sat, 16 Apr 2022 23:25:30 +0000
Message-ID: <168904.rc851681497@nixpkgs.nixlore.dev>
In-Reply-To: <168904.rc851680005@nixpkgs.nixlore.dev>
References: <168904@nixpkgs.nixlore.dev> <168904.rc851680005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168904#discussion_r851681497
X-GitHub-Login: hyphenrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -78,6 +78,9 @@ buildGoModule rec {
>      substituteInPlace providers/vendor.conf \
>        --replace "provider = riseup" "provider = ${provider}"
>  
> +    substituteInPlace $out/share/applications/${provider}-vpn.desktop \

Ah yes my bad, I moved it from `postInstall` and forgot to fix the path. Sorry for the silly mistake and thanks for catching it!
