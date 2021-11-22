From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Mon, 22 Nov 2021 13:01:27 +0000
Message-ID: <146623.rc754253785@nixpkgs.nixlore.dev>
In-Reply-To: <146623.patch.4fa5db2775dd@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev> <146623.patch.4fa5db2775dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r754253785
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/p2pool/default.nix b/pkgs/applications/misc/p2pool/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [ libuv zeromq libsodium gss hwloc openssl ];
> +
> +  installPhase = ''
> +    install -vD p2pool $out/bin/p2pool
> +  '';

It's inconvenient, but you need to run the pre/post hooks when overriding a phase:
```suggestion
  installPhase = ''
    runHook preInstall
    install -vD p2pool $out/bin/p2pool
    runHook preInstall
  '';
```
