From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Tue, 23 Aug 2022 19:44:42 +0000
Message-ID: <188035.rc953047705@nixpkgs.nixlore.dev>
In-Reply-To: <188035.r1082745331@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev> <188035.r1082745331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#discussion_r953047705
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/builder/default.nix b/pkgs/development/tools/gomod2nix/builder/default.nix
> @@ -0,0 +1,387 @@
> [...]
> +      name = "${baseNameOf goPackagePath}_${version}";
> +      builder = ./fetch.sh;
> +      inherit goPackagePath version;
> +      nativeBuildInputs = [ go jq ];
> +      outputHashMode = "recursive";
> +      outputHashAlgo = null;
> +      outputHash = hash;
> +      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

would be set by adding `cacert` in `nativeBuildInputs`

```suggestion
```
