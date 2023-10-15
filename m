From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gama: refactor
Date: Sun, 15 Oct 2023 07:58:25 +0000
Message-ID: <260146.rc1359806548@nixpkgs.nixlore.dev>
In-Reply-To: <260146.patch.a16397ca1d61@nixpkgs.nixlore.dev>
References: <260146@nixpkgs.nixlore.dev> <260146.patch.a16397ca1d61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260146#discussion_r1359806548
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gama/package.nix b/pkgs/by-name/ga/gama/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  doCheck = true;
> +
> +  passthru.tests.run = runCommand "gama-test-run" {
> +    local = ./.;
> +    nativeBuildInputs = [finalAttrs.finalPackage];
> +  } ''
> +    diff -U3 --color=auto <(gama-local $local/example.xml) <(cat $local/result.xml);
> +    diff -U3 --color=auto <(gama-local $local/example.yaml) <(cat $local/result.yaml);

The test xml files contain system specific info so the CI fails for non `x86_64-linux`

Maybe only test the yaml since that seems reproducible, should be sufficient.
