From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Thu, 22 Jun 2023 20:40:05 +0000
Message-ID: <238857.rc1239010255@nixpkgs.nixlore.dev>
In-Reply-To: <238857.rc1238543239@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.rc1238543239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1239010255
X-GitHub-Login: SuperSandro2000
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

keeping those things in buildInputs is wrong and not how it is supposed to be used. Also please rather patch openvpn directly as this is not an issue that is purely on pritunl.
