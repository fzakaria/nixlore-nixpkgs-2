From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add NordVPN Package and Module
Date: Sat, 31 Jul 2021 13:02:35 +0000
Message-ID: <132082.rc680356888@nixpkgs.nixlore.dev>
In-Reply-To: <132082.patch.55a619461421@nixpkgs.nixlore.dev>
References: <132082@nixpkgs.nixlore.dev> <132082.patch.55a619461421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132082#discussion_r680356888
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nordvpn/default.nix b/pkgs/tools/networking/nordvpn/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" "distPhase" ];
> +
> +  unpackPhase = "dpkg -x $src unpacked";
> +
> +  installPhase = ''
> +    mkdir -p $out/
> +    sed -i 's;ExecStart=.*;;g' unpacked/usr/lib/systemd/system/nordvpnd.service

Good idea. We can just replace the FHS path with the derivation path and drop the custom `ExecStart` in the `.service`. Either way.
