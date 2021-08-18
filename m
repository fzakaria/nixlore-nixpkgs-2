From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: init at 4.9.0
Date: Wed, 18 Aug 2021 21:30:20 +0000
Message-ID: <134627.rc691618024@nixpkgs.nixlore.dev>
In-Reply-To: <134627.patch.a16be86326e2@nixpkgs.nixlore.dev>
References: <134627@nixpkgs.nixlore.dev> <134627.patch.a16be86326e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134627#discussion_r691618024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ++ (if buildBpf then [] else ["-DOSQUERY_BUILD_BPF=OFF"]);
> +
> +  installPhase = ''
> +    mkdir dist
> +    export DESTDIR="$(pwd)/dist"
> +    cmake --build . --target install
> +    cp -r ./dist/$out $out
> +  '';

Can we set cmakeFlags or so to avoid overwriting installPhase?
