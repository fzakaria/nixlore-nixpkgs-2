From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Mon, 28 Jun 2021 21:34:33 +0000
Message-ID: <128262.rc660132189@nixpkgs.nixlore.dev>
In-Reply-To: <128262.rc659340595@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev> <128262.rc659340595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262#discussion_r660132189
X-GitHub-Login: SuperSandro2000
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

``/opt/awsvpnclient`` wont work anyway and if we change the path anyway we can also rewrite it to $out/lib etc.
