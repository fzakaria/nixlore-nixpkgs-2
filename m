From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Tue, 03 May 2022 20:53:43 +0000
Message-ID: <169966.rc864252921@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc863866339@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc863866339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r864252921
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -0,0 +1,343 @@
> [...]
> +    sha256 = "sha256-+JE1KnRfawcaBannIyEr1TNZTF7YXRYYaFMVq0/erbM=";
> +  };
> +
> +  unpackPhase = ''
> +    ${vmware-unpack-env}/bin/vmware-unpack-env -c "sh ${src} --extract unpacked"
> +  '';
> +
> +  installPhase = ''

I used Ubuntu VM and compared list of files that vmware-installer copied. Installation process and components didn't changed much in 7 years.

`vmware-installer` itself is complicated beast, it uses hardcoded FHS pathes all over the place and even evals hidden in binary bundle python code + shell scripts, so fixing it for nix build purpose is more complicated and hacky that copying files manually in `installPhase`.
