From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cypari2, cysignals: updates
Date: Wed, 24 Mar 2021 21:47:07 +0000
Message-ID: <117123.rc600896018@nixpkgs.nixlore.dev>
In-Reply-To: <117123.rc600891196@nixpkgs.nixlore.dev>
References: <117123@nixpkgs.nixlore.dev> <117123.rc600891196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117123#discussion_r600896018
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -101,6 +101,9 @@ stdenv.mkDerivation rec {
>        excludes = ["tst/testinstall/stringobj.tst"];
>        sha256 = "1mz5b4mbw2jdd1ypp5s0dy6pp0jsvwsxr2dm4kbkls20r1r192sc";
>      })
> +
> +    # fixes aarch64 gc crashes: https://github.com/gap-system/gap/pull/3965
> +    ./mark-genstackfuncbags-as-noinline.patch

I appreciate the suggestion! I tried doing this originally, but there was a previous upstream change at the exact same line (adding the `static` keyword to the method definition) so the patch didn't apply.
