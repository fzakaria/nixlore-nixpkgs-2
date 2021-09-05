From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: 3.9.1 -> 3.10.0
Date: Sun, 05 Sep 2021 19:25:40 +0000
Message-ID: <134801.rc702466323@nixpkgs.nixlore.dev>
In-Reply-To: <134801.rc702459465@nixpkgs.nixlore.dev>
References: <134801@nixpkgs.nixlore.dev> <134801.rc702459465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134801#discussion_r702466323
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlohmann_json/default.nix b/pkgs/development/libraries/nlohmann_json/default.nix
> @@ -1,35 +1,39 @@
> [...]
>  
> -  # A test cause the build to timeout https://github.com/nlohmann/json/issues/1816
> -  #doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
> -  doCheck = false;
> +  # skip tests that require git or modify “installed files”
> +  preCheck = ''
> +    checkFlagsArray+=("ARGS=-LE 'not_reproducible|git_required'")
> +  '';

Use of `checkFlagsArray` is deliberate — otherwise the arguments are split at the space.
