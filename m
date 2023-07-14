From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Fri, 14 Jul 2023 15:35:22 +0000
Message-ID: <238857.rc1263872062@nixpkgs.nixlore.dev>
In-Reply-To: <238857.rc1238543239@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.rc1238543239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1263872062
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

> But I'd say it's not right to patch `openvpn`; not passing environment variables to hook scripts is the expected/well documented/upstream behavior of openvpn, and changing it could break other stuff which depend on this behavior.

But not passing down PATH is in the context of nixos rather severe because you almost everything.

> Just Pritunl specifically expect the shell utils it hardcodes in the hook scripts to be available on system shell's default PATH, but of course this doesn't work for NixOS, so we need openvpn to be wrapped only for this case, to make the store tools we choose be passed to hook scripts.

we can't patch that and just amend our paths to that? Or why don't we patch the scrips themselves?

> An alternative would be to substitute the shebangs from `runtimeShell` to some `bash` derivation/wrapper which exports PATH before running the script. Then default openvpn would work. Is there some common idiom for this interpreter? Or would this be achieved with a normal wrapper for bash, and using it as shebang interpreter for the hook scripts?

We could use the binaryWrapper for that but we should first see if we can't avoid that.
