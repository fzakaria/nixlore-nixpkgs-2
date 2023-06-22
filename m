From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Thu, 22 Jun 2023 13:47:53 +0000
Message-ID: <238857.rc1238558894@nixpkgs.nixlore.dev>
In-Reply-To: <238857.rc1238543493@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.rc1238543493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1238558894
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
> @@ -1,27 +1,144 @@
> [...]
> +        mkdir -p $out/bin
> +        makeWrapper ${openvpn}/bin/openvpn $out/bin/openvpn \
> +          --prefix PATH : ${lib.makeBinPath buildInputs} \
> +          --add-flags "--setenv PATH \$PATH"
> +      '';
> +    in lib.optionalString stdenv.isLinux ''
> +      wrapProgram $out/bin/pritunl-client-service \
> +        --prefix PATH : "${lib.makeBinPath ([openvpn-wrapped] ++ buildInputs)}"

As I mentioned, just wanted to provide the same utils to both for consistency, because it's the service which hardcode the hook scripts and refers to the shell utils, but yes, it's only strictly required by openvpn (which run said scripts).
