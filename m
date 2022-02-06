From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Sun, 06 Feb 2022 14:58:23 +0000
Message-ID: <157197.rc800191382@nixpkgs.nixlore.dev>
In-Reply-To: <157197.rc800172649@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev> <157197.rc800172649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#discussion_r800191382
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btdu/default.nix b/pkgs/tools/misc/btdu/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      cp btdu $out/bin/
> +    '';
> +
> +    postInstall = ''
> +      ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc} $(readlink -f $out/lib/libdruntime-ldc-shared)

I've tested here and it still references ldc:
```
/nix/store/jcb7fny2k03pfbdqk1hcnh12bxgax6vf-glibc-2.33-108
/nix/store/3y4g885qcv7wmzczcgiz4xgshy75snd3-ncurses-6.3
/nix/store/92wmg8niqrvwxsfigh5hhjpb0y9ska1i-zlib-1.2.11
/nix/store/dphabgk0ha7pzp4ca9sdry6fhvpin1lv-curl-7.81.0
/nix/store/z85pkakmhsj4pv8n44y7pw55hqvqn4zy-tzdata-2021e
/nix/store/4i6ff0409wip24r1hcjmych3mylw6i9s-ldc-1.27.1
```
this $out/lib/libdruntime-ldc-shared that actually confuses me the most.
