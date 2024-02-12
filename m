From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Mon, 12 Feb 2024 11:55:27 +0000
Message-ID: <244062.rc1486081566@nixpkgs.nixlore.dev>
In-Reply-To: <244062.rc1484370644@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.rc1484370644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1486081566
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

I am not sure why the ofborg build fails and am not able to reproduce that error. I tried building it with the command described in [the ofborg readme](https://github.com/NixOS/ofborg?tab=readme-ov-file#how-does-ofborg-call-nix-build) but it did not fail for me.

~The build fails during the checkPhase which tests if the result is able to synthesize a simple program. I assume that ofborg builds a correct and working binary, but has some problems executing the checkPhase correctly. Bambu does spawn multiple processes at runtime that communicate with each other via signals, maybe that is a problem for ofborg. Setting doCheck to false would mitigate these problems, but then the checkPhase would never run.~

~Is there any way to check if hydra also fails to build the package?~

~EDIT: I managed to reproduce the failure on non nixos machines and am currently investigating~

EDIT 2: The build fails when using too many cores. 16 tasks consistently produce a working result but with more than 112 tasks it always fails
