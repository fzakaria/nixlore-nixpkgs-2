From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Mon, 09 Aug 2021 13:57:43 +0000
Message-ID: <128262.rc685217252@nixpkgs.nixlore.dev>
In-Reply-To: <128262.rc661009487@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev> <128262.rc661009487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262#discussion_r685217252
X-GitHub-Login: mausch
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

This seems to happen with all dotnet applications, no idea why.
IMHO just slap a comment to explain setting this, as in https://github.com/NixOS/nixpkgs/pull/114162/files#diff-07dd1ac705a7596aa88012cb4ed0854081fcb79530bfd88b06b5510c7fe0c571R24-R26
