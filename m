From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otel-cli: 0.0.20 -> 0.1.0
Date: Thu, 02 Feb 2023 22:20:57 +0000
Message-ID: <214237.rc1095150275@nixpkgs.nixlore.dev>
In-Reply-To: <214237.patch.9dafc0d27e3a@nixpkgs.nixlore.dev>
References: <214237@nixpkgs.nixlore.dev> <214237.patch.9dafc0d27e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214237#discussion_r1095150275
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -1,24 +1,28 @@
> [...]
> +  preCheck =
> +    ''
> +      ln -s $GOPATH/bin/otel-cli .
> +    ''
> +    + lib.optionalString (!stdenv.isDarwin) ''
> +      substituteInPlace main_test.go \
> +        --replace 'const minimumPath = `/bin:/usr/bin`' 'const minimumPath = `${lib.makeBinPath [getent]}`'
> +    '';

Also for this, if there is no actual change.
