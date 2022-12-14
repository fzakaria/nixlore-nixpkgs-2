From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.20
Date: Wed, 14 Dec 2022 20:56:06 +0000
Message-ID: <203582.rc1048963882@nixpkgs.nixlore.dev>
In-Reply-To: <203582.patch.56a9ace93351@nixpkgs.nixlore.dev>
References: <203582@nixpkgs.nixlore.dev> <203582.patch.56a9ace93351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203582#discussion_r1048963882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [ getent ];
> +
> +  preCheck = ''
> +    ln -s $GOPATH/bin/otel-cli .
> +    substituteInPlace main_test.go --replace \
> +      'const minimumPath = `/bin:/usr/bin`' \
> +      'const minimumPath = `'"$PATH"'`'

```suggestion
    substituteInPlace main_test.go \
      --replace 'const minimumPath = `/bin:/usr/bin`' 'const minimumPath = `'"$PATH"'`'
```
