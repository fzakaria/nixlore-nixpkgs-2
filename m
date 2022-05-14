From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] (k)vdo: init
Date: Sat, 14 May 2022 14:14:14 +0000
Message-ID: <154981.rc872984774@nixpkgs.nixlore.dev>
In-Reply-To: <154981.patch.4b3ebfb126c3@nixpkgs.nixlore.dev>
References: <154981@nixpkgs.nixlore.dev> <154981.patch.4b3ebfb126c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154981#discussion_r872984774
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lvm2/default.nix b/nixos/tests/lvm2/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, kernelVersionsToTest ? [ "4.19" "5.4" "5.10" "5.15" "latest" ]
> +}:
> +
> +# For quickly running a test, the nixosTests.lvm2.lvm-thinpool-linux-latest attribute is recommended
> +let
> +  tests = let callTest = p: lib.flip (import p) { inherit system pkgs; }; in {
> +    thinpool = { test = callTest ./thinpool.nix; kernelFilter = lib.id; };
> +    # we would like to test all versions, but the kernel module currently does not compile against the other versions

Can't we mark the kernel module as broken then for other kernel versions? Took me an hour to see my error…
