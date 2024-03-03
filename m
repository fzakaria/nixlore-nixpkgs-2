From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Sun, 03 Mar 2024 01:09:41 +0000
Message-ID: <244062.rc1510123019@nixpkgs.nixlore.dev>
In-Reply-To: <244062.rc1484370644@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.rc1484370644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1510123019
X-GitHub-Login: zebreus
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

Parallel building with to many tasks can apparently lead to a broken build. This was not an issue for me when building locally, but ofborg has way more cores than I do.

Disabling parallel builds solved that issue. However, ofborg builds now exceed the one hour timelimit which causes them to fail. This is just a ofborg problem, the generated binaries work fine and pass the check.
