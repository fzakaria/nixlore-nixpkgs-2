From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Fri, 14 Jul 2023 15:47:47 +0000
Message-ID: <238857.rc1263883268@nixpkgs.nixlore.dev>
In-Reply-To: <238857.rc1238543239@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.rc1238543239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1263883268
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

The scripts are not in store, they're hardcoded and written dynamically to `/tmp` by the go code; I've patched the shebang there, but trying to figure out every utils it calls is really error-prone, if/when they update those scripts in some update. I think this providing some basic utils in PATH is the best we can do for now, as it's done only in the wrapped executable anyway.
