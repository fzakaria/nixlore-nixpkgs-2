From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Tue, 31 Jan 2023 09:09:07 +0000
Message-ID: <200788.rc1091639040@nixpkgs.nixlore.dev>
In-Reply-To: <200788.rc1091579217@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev> <200788.rc1091579217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#discussion_r1091639040
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  ];
> +  buildInputs = [
> +    openssl
> +    fontconfig
> +  ];
> +
> +  postInstall = ''
> +    cp ${go-turbo}/bin/turbo $out/bin/go-turbo

It is safe, symlinks are encoded as strings in the resulting NAR, thus the reference to go-turbo would be correctly scanned.
