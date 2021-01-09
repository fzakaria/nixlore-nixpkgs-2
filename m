From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Sat, 09 Jan 2021 16:08:35 +0000
Message-ID: <105709.rc554442965@nixpkgs.nixlore.dev>
In-Reply-To: <105709.rc554430940@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.rc554430940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r554442965
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys/default.nix b/pkgs/development/compilers/symbiflow-yosys/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  # when using ABCEXTERNAL
> +  #
> +  # add a symlink to fake things so that both variants work the same way.
> +  postInstall = ''
> +    ln -sfv ${localAbc-verifier}/bin/abc $out/bin/yosys-abc
> +
> +    mkdir -p $out/share/yosys/plugins
> +    for plugin in $plugins; do

It symlinks the plugins as expected, I don't think an inherit is necessary.
