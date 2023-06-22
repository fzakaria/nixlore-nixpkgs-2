From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Thu, 22 Jun 2023 13:37:45 +0000
Message-ID: <238857.rc1238543901@nixpkgs.nixlore.dev>
In-Reply-To: <238857.patch.82fc0c6e96d9@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.patch.82fc0c6e96d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1238543901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
> @@ -1,27 +1,144 @@
> [...]
> +          --prefix PATH : ${lib.makeBinPath buildInputs} \
> +          --add-flags "--setenv PATH \$PATH"
> +      '';
> +    in lib.optionalString stdenv.isLinux ''
> +      wrapProgram $out/bin/pritunl-client-service \
> +        --prefix PATH : "${lib.makeBinPath ([openvpn-wrapped] ++ buildInputs)}"
> +      substituteInPlace $out/lib/systemd/system/pritunl-client.service \
> +        --replace "/usr" "$out"

We could also do this in postInstall
