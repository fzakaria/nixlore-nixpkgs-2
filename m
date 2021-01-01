From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Fri, 01 Jan 2021 02:36:18 +0000
Message-ID: <107599.rc550721318@nixpkgs.nixlore.dev>
In-Reply-To: <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
References: <107599@nixpkgs.nixlore.dev> <107599.patch.0418760037f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107599#discussion_r550721318
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -0,0 +1,225 @@
> [...]
> +    runHook postUnpack
> +  '';
> +
> +  # unpackPhase for aarch64 .zip.
> +  ovftoolAarch64UnpackPhase = ''
> +    runHook preUnpack
> +
> +    ${unzip}/bin/unzip ${ovftoolSource}

unzip belongs into nativeBuildInputs.
