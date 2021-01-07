From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appgate-sdp: init at 5.1.2
Date: Thu, 07 Jan 2021 13:39:42 +0000
Message-ID: <108402.rc553332043@nixpkgs.nixlore.dev>
In-Reply-To: <108402.patch.239fa096b47e@nixpkgs.nixlore.dev>
References: <108402@nixpkgs.nixlore.dev> <108402.patch.239fa096b47e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108402#discussion_r553332043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/appgate-sdp/default.nix b/pkgs/applications/networking/appgate-sdp/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +    substituteInPlace $out/opt/appgate/linux/nm.py --replace "/usr/sbin/dnsmasq" "${dnsmasq}/bin/dnsmasq"
> +    substituteInPlace $out/opt/appgate/linux/set_dns \
> +      --replace "service appgate-resolver stop" "${systemd.out}/bin/systemctl stop appgate-resolver" \
> +      --replace "/etc/appgate.conf" "$out/etc/appgate.conf"
> +
> +  '';
> +  postFixup = ''

```suggestion
  '';

  postFixup = ''
```
