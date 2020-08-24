From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grex: init at 1.1.0
Date: Mon, 24 Aug 2020 23:50:05 +0000
Message-ID: <95316.rc475973345@nixpkgs.nixlore.dev>
In-Reply-To: <95316.patch.2a737ef26bcb@nixpkgs.nixlore.dev>
References: <95316@nixpkgs.nixlore.dev> <95316.patch.2a737ef26bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95316#discussion_r475973345
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grex/default.nix b/pkgs/tools/misc/grex/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildInputs = [ zlib ]
> +  ++ stdenv.lib.optionals stdenv.isDarwin [
> +    libiconv darwin.apple_sdk.frameworks.Security ]
> +  ;
> +
> +  # Some tests fail, but Travis ensures a proper build
> +  doCheck = false;
> +

don't feel really strongly about this, but I can't think of another way to very that darwin works:
```suggestion
  doCheck = false;

  doInstallCheck = true;
  installCheckPhase = ''
    $out/bin/grex --help > /dev/null
  '';
```
