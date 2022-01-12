From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Wed, 12 Jan 2022 06:38:19 +0000
Message-ID: <128262.rc782747887@nixpkgs.nixlore.dev>
In-Reply-To: <128262.rc661009487@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev> <128262.rc661009487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262#discussion_r782747887
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
> @@ -62,17 +63,19 @@ stdenv.mkDerivation rec {
> [...]
>            --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
> -          --set NIX_REDIRECTS /opt/awsvpnclient=$out/awsvpnclient \
> +          --set NIX_REDIRECTS /opt/awsvpnclient=$out/lib/awsvpnclient \
>            "''${gappsWrapperArgs[@]}"
>        done
>      '';
> 
> +  dontStrip = true;

Good call, added a note in baef5fe
