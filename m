From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Sat, 31 Dec 2022 14:30:58 +0000
Message-ID: <186810.rc1059651891@nixpkgs.nixlore.dev>
In-Reply-To: <186810.patch.be4a41abc677@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev> <186810.patch.be4a41abc677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#discussion_r1059651891
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/windmill/default.nix b/pkgs/servers/windmill/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config pythonEnv deno go nsjail bash lld makeWrapper swagger-cli rustfmt-nightly ];
> +
> +  buildInputs = [ openssl go];
> +
> +  preBuild = ''
> +    cd ..

pushd + popd is a better team-up for this.
