From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kssd: 1.1 -> 2.21; enable aarch64-linux support
Date: Fri, 03 Nov 2023 03:21:59 +0000
Message-ID: <243431.rc1381126010@nixpkgs.nixlore.dev>
In-Reply-To: <243431.rc1378598383@nixpkgs.nixlore.dev>
References: <243431@nixpkgs.nixlore.dev> <243431.rc1378598383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243431#discussion_r1381126010
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kssd/default.nix b/pkgs/applications/science/biology/kssd/default.nix
> @@ -1,38 +1,46 @@
> [...]
> +
> +    install -vD kssd $out/bin/kssd
> +
> +    runHook postInstall
>    '';
>  
> +  passthru.tests = {
> +    simple = runCommand "${finalAttrs.pname}-test" { } ''

I have tried changing the parameters and truncating the test data, but I cannot reduce the memory usage below 2 GB.
CI is grayed out, but would such a test be acceptable?
