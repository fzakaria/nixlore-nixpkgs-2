From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skipper: init at 3.2.25.1701
Date: Mon, 05 Apr 2021 23:55:43 +0000
Message-ID: <99233.rc607399737@nixpkgs.nixlore.dev>
In-Reply-To: <99233.patch.fc34784b8dc3@nixpkgs.nixlore.dev>
References: <99233@nixpkgs.nixlore.dev> <99233.patch.fc34784b8dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99233#discussion_r607399737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/inventic/skipper.nix b/pkgs/applications/editors/inventic/skipper.nix
> @@ -0,0 +1,60 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    mv ./libs/libQtitan*.so* $out/lib
> +    rm -r ./libs ./bearer ./platforms
> +
> +    mkdir -p $out/opt
> +    chmod +x ./Skipper
> +    mv ./* $out/opt

nixpkgs has not directory named opt in $out. Please move binaries to $out/bin.
