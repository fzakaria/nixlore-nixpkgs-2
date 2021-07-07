From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 07 Jul 2021 18:11:54 +0000
Message-ID: <129432.rc665602189@nixpkgs.nixlore.dev>
In-Reply-To: <129432.rc664615572@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.rc664615572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r665602189
X-GitHub-Login: RealityAnomaly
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

Changed.
