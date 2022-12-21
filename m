From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Obsidian: 1.0.3 -> 1.1.8
Date: Wed, 21 Dec 2022 20:19:00 +0000
Message-ID: <207111.rc1054808110@nixpkgs.nixlore.dev>
In-Reply-To: <207111.patch.ed7783aad6a2@nixpkgs.nixlore.dev>
References: <207111@nixpkgs.nixlore.dev> <207111.patch.ed7783aad6a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207111#discussion_r1054808110
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -12,20 +12,20 @@
> [...]
> +    maintainers = with maintainers; [ atila conradmearns zaninime opeik berryp ];
>    };
>  
>    filename = if stdenv.isDarwin then "Obsidian-${version}-universal.dmg" else "obsidian-${version}.tar.gz";
>    src = fetchurl {
>      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/${filename}";
> -    sha256 = if stdenv.isDarwin then "sha256-DYF9fEpZaP4tD/eeZAegDahR7UZyroqNB9bn2U7sgXs=" else "sha256-MpQk5g4184ZkCAjLU5Ug0ReWgVADskS1QuMcnPdNofs=";
> +    sha256 = if stdenv.isDarwin then "047cqlyc7s3xf7f5va7gf6ay898lrx34jn06w36a76004qj33bvs" else "1p8l9hpcarlg7ky4p75nd2cbn9rdfs3v2fgd1bkh4gs0vnsryr0h";

Any reason for changing the hashes to the old-style ones? You might want to convert them to the newer SRI format in case the tool you used only produces the old ones: https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-hash-to-sri.html
