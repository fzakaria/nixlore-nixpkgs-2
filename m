From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] udp2raw: init at 20200818.0
Date: Thu, 10 Nov 2022 04:02:05 +0000
Message-ID: <200430.rc1018630900@nixpkgs.nixlore.dev>
In-Reply-To: <200430.rc1018607878@nixpkgs.nixlore.dev>
References: <200430@nixpkgs.nixlore.dev> <200430.rc1018607878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200430#discussion_r1018630900
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/udp2raw/default.nix b/pkgs/tools/networking/udp2raw/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeBuildInputs = [ glibc.static ];
> +
> +  dontConfigure = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin/
> +    cp udp2raw $out/bin/udp2raw

or just replace `mkdir`&`cp` to `install -D udp2raw $out/bin/udp2raw`
