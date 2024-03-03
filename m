From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Sun, 03 Mar 2024 19:15:04 +0000
Message-ID: <244062.rc1510355687@nixpkgs.nixlore.dev>
In-Reply-To: <244062.rc1484370644@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.rc1484370644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1510355687
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu/package.nix b/pkgs/by-name/ba/bambu/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    EOT
> +    cat <<EOT >> testbench.xml
> +    <?xml version="1.0"?>
> +    <function>
> +      <testbench numbers_length="5" numbers="{31, 73, 69, 54, 10}" out_max="{0}" out_min="{0}" />
> +    </function>
> +    EOT
> +    $out/bin/bambu min_max.cpp --top-fname=min_max --generate-tb=testbench.xml --simulate --simulator=VERILATOR -v4 --compiler=I386_CLANG16 -O5

You can do

```
if (( $NIX_BUILD_CORES > X)); then
  NIX_BUILD_CORES=X
fi
```
replace X with a core amount you think will be safe

in `preConfigure` or `preBuild` to keep the core amount at a safe number
