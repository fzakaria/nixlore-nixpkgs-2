From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 8.0.1 -> 9.0.0
Date: Mon, 22 May 2023 19:54:19 +0000
Message-ID: <233443.rc1200981847@nixpkgs.nixlore.dev>
In-Reply-To: <233443.patch.4a01ba47ee01@nixpkgs.nixlore.dev>
References: <233443@nixpkgs.nixlore.dev> <233443.patch.4a01ba47ee01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233443#discussion_r1200981847
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -1,27 +1,29 @@
> [...]
> -  cargoHash = "sha256-A2JhjRFKPltHubiJYHBXj2H4cdU43Y2x6UjEpRGPX7U=";
> +  cargoHash = "sha256-GkL78aAIGdSlcxeRTIVp1jcXIg1ZtvB2LNIoPEViNcs=";
>  
>    cargoBuildFlags = [ "--package" "wasmtime-cli" "--package" "wasmtime-c-api" ];
>  
>    outputs = [ "out" "dev" ];
>  
> +  propagatedBuildInputs = lib.optionals stdenv.isDarwin [ Security ];

Why propagatedBuildInputs as opposed to buildInputs?
