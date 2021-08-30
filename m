From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abuild: init at 3.7.0
Date: Mon, 30 Aug 2021 13:20:44 +0000
Message-ID: <136089.rc698481856@nixpkgs.nixlore.dev>
In-Reply-To: <136089.patch.fdad7052146e@nixpkgs.nixlore.dev>
References: <136089@nixpkgs.nixlore.dev> <136089.patch.fdad7052146e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136089#discussion_r698481856
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/abuild/default.nix b/pkgs/development/tools/abuild/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  patchPhase = ''
> +    substituteInPlace ./Makefile \
> +      --replace '-Werror' '-Wno-error' \
> +      --replace 'chmod' 'echo'

The issue is more likely https://gitlab.alpinelinux.org/alpine/abuild/-/blob/10ad48d1feb4a7a663674f4ad41003f03cf20149/Makefile#L107 – Nix store cannot contain SETUID files.
