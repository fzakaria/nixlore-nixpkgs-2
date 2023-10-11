From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Wed, 11 Oct 2023 16:38:50 +0000
Message-ID: <220616.rc1355357532@nixpkgs.nixlore.dev>
In-Reply-To: <220616.patch.daaec93c08fd@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev> <220616.patch.daaec93c08fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#discussion_r1355357532
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nordvpn/default.nix b/pkgs/applications/networking/nordvpn/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    ln -s ${nordVPNBase}/var $out/
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "CLI client for NordVPN";
> +    homepage = "https://www.nordvpn.com";
> +    license = licenses.unfree;

The Nord client is [GPLv3](https://github.com/NordSecurity/nordvpn-linux/blob/main/LICENSE.md). Only their platform is paid and closed, the client can be used to connect to another provider or a self-hosted server.

It seems to me like the same situation as Pulumi, where the client is open and the platform which it connects by default isn't. Pulumi is not marked as [unfree](https://github.com/NixOS/nixpkgs/blob/5a237aecb57296f67276ac9ab296a41c23981f56/pkgs/tools/admin/pulumi/default.nix#L115) so I think the Nord should also not be unfree
