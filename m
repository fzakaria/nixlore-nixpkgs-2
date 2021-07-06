From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Tue, 06 Jul 2021 14:37:18 +0000
Message-ID: <129432.rc664615572@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.1da7b6b1284d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r664615572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-sgx/default.nix b/pkgs/os-specific/linux/intel-sgx/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +        --replace '$(RM) -rf openmp_code' 'echo >/dev/null' \
> +        --replace 'git clone' 'true || git clone'
> +
> +    substituteInPlace psw/ae/aesm_service/source/CMakeLists.txt \
> +        --replace '/usr/bin/getconf' '${getconf}/bin/getconf'
> +  '';
> +
> +  preBuild = ''

postUnpack is probably better.
