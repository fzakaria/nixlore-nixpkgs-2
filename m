From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashblog: init at unstable-2022-03-26
Date: Thu, 21 Apr 2022 23:27:55 +0000
Message-ID: <169636.rc855661726@nixpkgs.nixlore.dev>
In-Reply-To: <169636.patch.f18e2de0b6a3@nixpkgs.nixlore.dev>
References: <169636@nixpkgs.nixlore.dev> <169636.patch.f18e2de0b6a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169636#discussion_r855661726
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/bashblog/default.nix b/pkgs/tools/text/bashblog/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [ pandoc ];
> +
> +  patches = [
> +    ./0001-Setting-markdown_bin.patch
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

You should do your patches before you install.

Also, add `patchShebangs` to your inputs and add `patchShebangs bb.sh`, so that you don't need `makeWrapper`.
