From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glorytun: init at 0.3.4
Date: Fri, 03 May 2024 07:16:52 +0000
Message-ID: <153356.rc1588825106@nixpkgs.nixlore.dev>
In-Reply-To: <153356.patch.a9efae408793@nixpkgs.nixlore.dev>
References: <153356@nixpkgs.nixlore.dev> <153356.patch.a9efae408793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153356#discussion_r1588825106
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/glorytun.nix b/nixos/modules/services/networking/glorytun.nix
> @@ -0,0 +1,238 @@
> [...]
> +  generatePathUnit =
> +    { glorytunInterfaceName, glorytunInterfaceConfig, pathCfg }:
> +    let
> +      dev = glorytunInterfaceName;
> +      oif = pathCfg.outboundInterfaceName;
> +      serviceName = pathUnitServiceName dev oif;
> +      preScript = ''
> +        SRC=$(${pkgs.iproute2}/bin/ip route get oif "${oif}" "${glorytunInterfaceConfig.remoteAddress}" | ${pkgs.gawk}/bin/awk '/src/{getline;print $0}' RS=' ')

```suggestion
        SRC=$(${lib.getExe pkgs.iproute2} route get oif "${oif}" "${glorytunInterfaceConfig.remoteAddress}" | ${lib.getExe pkgs.gawk} '/src/{getline;print $0}' RS=' ')
```
