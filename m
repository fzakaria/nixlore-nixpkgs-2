From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Sun, 27 Jun 2021 16:18:23 +0000
Message-ID: <128262.rc659344536@nixpkgs.nixlore.dev>
In-Reply-To: <128262.rc659340595@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev> <128262.rc659340595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262#discussion_r659344536
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -av etc opt/awsvpnclient usr/share $out
> +    mkdir -p $out/bin
> +    ln -s "$out/awsvpnclient/AWS VPN Client" "$out/bin/AWS VPN Client"
> +    ln -s "$out/awsvpnclient/Service/ACVC.GTK.Service" "$out/bin/ACVC.GTK.Service"

I wasn't sure what to do here - the package is meant to be installed in `/opt` and all executables and libraries are under `/opt/awsvpnclient` in the package. Would it be better to just copy `opt` to `$out/opt`? (I think the binaries hardcode the `/opt/awsvpnclient` path, which is what made the redirects necessary, but it seems like we'd need to preserve the structure).
