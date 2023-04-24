From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Mon, 24 Apr 2023 09:33:09 +0000
Message-ID: <227914.rc1175026487@nixpkgs.nixlore.dev>
In-Reply-To: <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.patch.d0594d2f4230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1175026487
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/utils.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/utils.nix
> @@ -0,0 +1,63 @@
> [...]
> +          chmod 555 ''${target}
> +        fi
> +      '';
> +    };
> +
> +  writeText = name: text: writeTextFile {inherit name text;};
> +
> +  mkKaemDerivation = args@{

Maybe we could make this like `runCommand`, so it feels familiar?
