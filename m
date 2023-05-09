From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix inputDerivation with passAsFile
Date: Tue, 09 May 2023 18:35:09 +0000
Message-ID: <230666.rc1188996350@nixpkgs.nixlore.dev>
In-Reply-To: <230666.patch.2023766e31d9@nixpkgs.nixlore.dev>
References: <230666@nixpkgs.nixlore.dev> <230666.patch.2023766e31d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230666#discussion_r1188996350
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -142,6 +142,21 @@ in
> [...]
> +    runCommand "test-inputDerivation" {
> +      exportReferencesGraph = [ "graph" inputDerivation ];
> +    } ''
> +      grep ${inputDerivation.dep1} graph
> +      grep ${inputDerivation.dep2} graph
> +      touch $out
> +    '';
> +

Test passes and catches a sabotaged implementation. :heavy_check_mark: :heavy_check_mark:
