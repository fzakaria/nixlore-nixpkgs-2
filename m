From: "nitsky" <nitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Mon, 12 Jul 2021 20:19:54 +0000
Message-ID: <128889.rc668228239@nixpkgs.nixlore.dev>
In-Reply-To: <128889.rc668221793@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.rc668221793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r668228239
X-GitHub-Login: nitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "sha256-2LXOPirhjAifKYPgngUJwEdGrKMYsRySr5TL2x2p8J0=";
> +  };
> +
> +  buildInputs = [ tbb zlib openssl ];
> +  nativeBuildInputs = [ autoPatchelfHook cmake xxHash ];
> +
> +  dontUseCmakeConfigure = true;
> +  EXTRA_LDFLAGS = "--ld-path=${llvmPackages_latest.lld}/bin/ld.lld";

I'm not sure, I just adopted this as a suggestion from @SCOTT-HAMILTON
