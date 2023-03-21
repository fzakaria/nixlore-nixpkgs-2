From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openra: 20190314 -> 20230225
Date: Tue, 21 Mar 2023 20:32:37 +0000
Message-ID: <220888.rc1143958930@nixpkgs.nixlore.dev>
In-Reply-To: <220888.rc1141514974@nixpkgs.nixlore.dev>
References: <220888@nixpkgs.nixlore.dev> <220888.rc1141514974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220888#discussion_r1143958930
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  postInstall = ''
> +    # Create the file so that the install_data script will not attempt to download it.
> +    # TODO: fetch the file and include it
> +    touch './IP2LOCATION-LITE-DB1.IPV6.BIN.ZIP'
> +
> +    # Install all the asset data
> +    sh -c '. ./packaging/functions.sh; install_data . "$out/lib/${pname}" cnc d2k ra'

That's the way the functions in `functions.sh` are called upstream, and I haven't found a better way to do it
