From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Fri, 09 Feb 2024 14:09:45 +0000
Message-ID: <244062.rc1484370644@nixpkgs.nixlore.dev>
In-Reply-To: <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.patch.845c55531fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1484370644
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

Ofborg build fails https://logs.ofborg.org/?key=nixos/nixpkgs.244062&attempt_id=e62a3879-58e7-47a5-bfff-09d84573c94c

```
....
kill failed: No such process
ERROR: MDPI driver: Abrupt exception: 6
ERROR: MDPI driver: Unable to send signal.
kill failed: No such process
ERROR: MDPI driver: Abrupt exception: 6
ERROR: MDPI driver: Unable to send signal.
kill failed: No such process
ERROR: MDPI driver: Abrupt exception: 6
ERROR: MDPI driver: Unable to send signal.
kill failed: No such process
ERROR: MDPI driver: Abrupt exception: 6
ERROR: MDPI driver: Unable to send signal.
kill failed: No such process
ERROR: MDPI driver: Abrupt exception: 6
ERROR: MDPI driver: Unable to send signal.
kill failed: No such process
ERROR: MDPI driver: Abrupt exception: 6
ERROR: MDPI driver: Unable to send signal.
kill failed: No such process
ERROR: MDPI driver: Abrupt exception: 6
ERROR: MDPI driver: Unable to send signal.
kill failed: No such process
Warning: Returned error code!
error -> The simulation does not end correctly
````
