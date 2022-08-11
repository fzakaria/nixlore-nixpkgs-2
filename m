From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signalbackup-tools: 20220711 -> 20220810
Date: Thu, 11 Aug 2022 02:27:19 +0000
Message-ID: <185963.rc943052088@nixpkgs.nixlore.dev>
In-Reply-To: <185963.patch.9077d5e321ca@nixpkgs.nixlore.dev>
References: <185963@nixpkgs.nixlore.dev> <185963.patch.9077d5e321ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185963#discussion_r943052088
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -1,30 +1,31 @@
> [...]
> -    $CXX $buildFlags */*.cc *.cc -lcrypto -lsqlite3 -o signalbackup-tools
> +
> +  buildInputs = [ openssl sqlite ];
> +  buildPhase = lib.optionalString stdenv.isDarwin ''
> +    export CXXFLAGS="-Wall -Wextra -Wshadow -Wold-style-cast -Woverloaded-virtual -pedantic -O3"
> +    export LDFLAGS="-Wall -Wextra -O3"
> +  '' + ''
> +    patchShebangs BUILDSCRIPT_MULTIPROC.bash44

This should probably move to `postPatch`, since it's patching the file.
