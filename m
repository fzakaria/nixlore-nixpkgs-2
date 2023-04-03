From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blast-bin: init at 2.13.0
Date: Mon, 03 Apr 2023 06:58:41 +0000
Message-ID: <224345.rc1155551750@nixpkgs.nixlore.dev>
In-Reply-To: <224345.rc1155532729@nixpkgs.nixlore.dev>
References: <224345@nixpkgs.nixlore.dev> <224345.rc1155532729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224345#discussion_r1155551750
X-GitHub-Login: wegank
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

So ideally they should be listed in both `nativeBuildInputs` and `buildInputs`. Well, I guess the change should not affect binaries, so maybe it is not necessary in this PR...
