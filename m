From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Thu, 22 Jun 2023 13:45:23 +0000
Message-ID: <238857.rc1238555668@nixpkgs.nixlore.dev>
In-Reply-To: <238857.rc1238543239@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.rc1238543239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1238555668
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
> @@ -1,27 +1,144 @@
> [...]
> +    '';
> +
> +    postFixup = let
> +      openvpn-wrapped = runCommand "openvpn-wrapped" {nativeBuildInputs = [makeWrapper];} ''
> +        mkdir -p $out/bin
> +        makeWrapper ${openvpn}/bin/openvpn $out/bin/openvpn \
> +          --prefix PATH : ${lib.makeBinPath buildInputs} \
> +          --add-flags "--setenv PATH \$PATH"

`pritunl-client-service` picks `openvpn` from its PATH, but openvpn doesn't pass down its PATH to the hook scripts (where the sh utils are needed), so I need to wrap to add the `--setenv PATH $PATH` argument, and at the same time also include the shell utils in its path to ensure they're not overriden. Also, the scripts are hardcoded.

Technically, I would not need those utils in `pritunl-client-service` or systemd unit directly, only on openvpn, but decided to keep it in `buildInputs` for clarity.
