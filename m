From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: init at 0.8.0
Date: Sun, 17 Dec 2023 16:05:12 +0000
Message-ID: <253056.rc1429199709@nixpkgs.nixlore.dev>
In-Reply-To: <253056.rc1429173786@nixpkgs.nixlore.dev>
References: <253056@nixpkgs.nixlore.dev> <253056.rc1429173786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253056#discussion_r1429199709
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plugdata/default.nix b/pkgs/applications/audio/plugdata/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    # Don't build LV2 plugin (it hangs), and don't automatically install
> +    sed -i 's/ LV2 / /g' CMakeLists.txt
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cd /build/source # build artifacts get put in the directory above the source directory for some reason?

ooh! good to know
