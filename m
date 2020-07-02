From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.delta: 0.1.1 -> 0.2.0
Date: Thu, 02 Jul 2020 04:30:51 +0000
Message-ID: <91977.rc448742387@nixpkgs.nixlore.dev>
In-Reply-To: <91977.patch.26c7b538cc9d@nixpkgs.nixlore.dev>
References: <91977@nixpkgs.nixlore.dev> <91977.patch.26c7b538cc9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91977#discussion_r448742387
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/delta/default.nix b/pkgs/applications/version-management/git-and-tools/delta/default.nix
> @@ -1,32 +1,44 @@
> [...]
>    LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
>  
> -  cargoSha256 = "07mjl751r9d88fnmnan0ip0m3vxqf51vq2y7k3g3yywcgasj9jgr";
> +  cargoSha256 = "0lzz32qh80s4dxr0d4pg0qagkn549lr4vbqknl2l0cmlq1bvvq6g";
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [ CoreFoundation libiconv Security ];

is `CoreFoundation` needed? I can build it without it
