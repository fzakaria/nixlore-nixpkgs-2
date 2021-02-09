From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password: add aarch64-linux platform and source
Date: Tue, 09 Feb 2021 21:36:57 +0000
Message-ID: <112552.rc573259375@nixpkgs.nixlore.dev>
In-Reply-To: <112552.rc573136749@nixpkgs.nixlore.dev>
References: <112552@nixpkgs.nixlore.dev> <112552.rc573136749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112552#discussion_r573259375
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -8,10 +8,12 @@ stdenv.mkDerivation rec {
> [...]
>          "i686-linux" = "https://cache.agilebits.com/dist/1P/op/pkg/v${version}/op_linux_386_v${version}.zip";
>          "x86_64-linux" = "https://cache.agilebits.com/dist/1P/op/pkg/v${version}/op_linux_amd64_v${version}.zip";
> +        "aarch64-linux" = "https://cache.agilebits.com/dist/1P/op/pkg/v${version}/op_linux_arm_v${version}.zip";
>        }.${stdenv.hostPlatform.system};
>        sha256 = {
>          "i686-linux" = "teoxscan+EZ76Q0sfKT6nt1w/LSsmDoiN2oh+NGO/4A=";
>          "x86_64-linux" = "nRK2GSwhQe5OgcAdR1fg0vUp3fzEkhwU/teIwsEEemw=";
> +        "aarch64-linux" = "0932bspm1likky1n0rg15d01gspkm1fns2ma82qyb91yr6d18ddk";

As long as it works :P

That's the new hash format called SRI that is used by `nixUnstable`. They're basically the same, but SRI hashes are base64 encoded. (Might be more subtle differences, but they're interchangeable AFAIK.)
