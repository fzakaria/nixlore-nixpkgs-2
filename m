From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.10.1 -> 0.11.0
Date: Wed, 14 Apr 2021 17:20:34 +0000
Message-ID: <118819.rc613435198@nixpkgs.nixlore.dev>
In-Reply-To: <118819.patch.a5aa71ee4734@nixpkgs.nixlore.dev>
References: <118819@nixpkgs.nixlore.dev> <118819.patch.a5aa71ee4734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118819#discussion_r613435198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
> @@ -3,22 +3,26 @@
> [...]
>    nativeBuildInputs = [ cmake pkg-config installShellFiles ];
>  
>    buildInputs = [ openssl ];
>  
> +  # TODO find a way to export TREMOR_PATH($out/share/lib) variable
>    postInstall = ''
> +    mkdir -p "$out/share/applications/"
> +    cp -r "${src}"/tremor-script/lib/ "$out/share"

```suggestion
    mkdir -p $out/share/applications/
    cp -r ${src}/tremor-script/lib/ $out/share
```
