From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Mon, 24 Apr 2023 18:13:06 +0000
Message-ID: <227753.rc1175632787@nixpkgs.nixlore.dev>
In-Reply-To: <227753.patch.c554c3519745@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev> <227753.patch.c554c3519745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#discussion_r1175632787
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  src = builtins.fetchTarball {
> +    url = "https://builds.r2.relay.so/v${version}/relay-v${version}-php"
> +      + phpVersion + "-" + variation.platform + ".tar.gz";
> +    sha256 = variation.hashes.${phpVersion} or (throw "Unsupported PHP version for relay ${phpVersion} on ${system}");
> +  };
> +  nativeBuildInputs = if stdenv.isDarwin then [ ] else [ autoPatchelfHook ];
> +  buildInputs = [ openssl zstd lz4 ];

Could you make the list one dependency per line? It will make future diffs nicer to read and `git blame` easier to use.

```suggestion
  nativeBuildInputs = lib.optionals (!stdenv.isDarwin) [
    autoPatchelfHook
  ];

  buildInputs = [
    openssl
    zstd
    lz4
  ];
```
