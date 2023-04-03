From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blast-bin: init at 2.13.0
Date: Mon, 03 Apr 2023 06:39:40 +0000
Message-ID: <224345.rc1155536836@nixpkgs.nixlore.dev>
In-Reply-To: <224345.rc1155532729@nixpkgs.nixlore.dev>
References: <224345@nixpkgs.nixlore.dev> <224345.rc1155532729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224345#discussion_r1155536836
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/blast/bin.nix b/pkgs/applications/science/biology/blast/bin.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = srcs.${stdenv.hostPlatform.system};
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;
> +
> +  nativeBuildInputs = lib.optional stdenv.isLinux [ autoPatchelfHook ];
> +
> +  buildInputs = [ python3 perl ] ++ lib.optionals stdenv.isLinux [ zlib bzip2 glib libxml2 ];

The results of blast-bin (and blast) have python scripts and perl scripts and they are treated as commands like others.
