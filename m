From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] quartus-prime-lite: improvements & fixes
Date: Tue, 10 Oct 2023 14:38:37 +0000
Message-ID: <257089.rc1352645899@nixpkgs.nixlore.dev>
In-Reply-To: <257089.patch.1da59d21ca45@nixpkgs.nixlore.dev>
References: <257089@nixpkgs.nixlore.dev> <257089.patch.1da59d21ca45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257089#discussion_r1352645899
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -47,46 +57,67 @@ in buildFHSEnvChroot rec {
> [...]
> +      "${unwrapped}"/modelsim_ase/bin/{vsim,vlog,vlib,vcom,vdel,vmap}
> +      "${unwrapped}"/modelsim_ase/linuxaloem/lmutil
> +    )
> +
> +    wrapper=$out/bin/${name}
> +    progs_wrapped=()
> +    for prog in ''${progs_to_wrap[@]}; do
> +        relname="''${prog#"${unwrapped}/"}"

I'm not up on my bash-isms, this is doing something like `realpath --relative-to "${unwrapped}" "$prog"`?
