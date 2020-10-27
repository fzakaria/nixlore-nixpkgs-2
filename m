From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flasm: init at 1.64
Date: Tue, 27 Oct 2020 15:14:20 +0000
Message-ID: <101828.rc512779220@nixpkgs.nixlore.dev>
In-Reply-To: <101828.rc512530500@nixpkgs.nixlore.dev>
References: <101828@nixpkgs.nixlore.dev> <101828.rc512530500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101828#discussion_r512779220
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flasm/default.nix b/pkgs/development/compilers/flasm/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip bison flex gperf ];
> +
> +  buildInputs = [ zlib ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv flasm $out/bin

```sh
  install -Dm755 flasm -t $out/bin
```
