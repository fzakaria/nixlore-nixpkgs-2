From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Tue, 29 Jun 2021 23:56:07 +0000
Message-ID: <128262.rc661038128@nixpkgs.nixlore.dev>
In-Reply-To: <128262.rc661009487@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev> <128262.rc661009487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262#discussion_r661038128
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

Without this I get
```
Failed to create CoreCLR, HRESULT: 0x80004005
```
when trying to run the binary (I found this workaround mentioned [here](https://github.com/actions/runner/issues/918#issuecomment-774140470)). Admittedly I don't really understand the issue or why this fixes it; would be good to know if there's a better solution.
