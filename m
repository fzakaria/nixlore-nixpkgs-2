From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syft: mark x86_64-darwin broken
Date: Fri, 20 May 2022 16:06:00 +0000
Message-ID: <173770.rc878310949@nixpkgs.nixlore.dev>
In-Reply-To: <173770.patch.a168dedd87af@nixpkgs.nixlore.dev>
References: <173770@nixpkgs.nixlore.dev> <173770.patch.a168dedd87af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173770#discussion_r878310949
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/syft/default.nix b/pkgs/tools/admin/syft/default.nix
> @@ -23,6 +23,8 @@ buildGoModule rec {
>    vendorSha256 = "sha256-nb7QcdmwAfYDTzCFNjs7uKwK/gng2iMD36ANaFSsftk=";
>  
>    nativeBuildInputs = [ installShellFiles ];
> +  buildInputs = lib.optionals (stdenv.isDarwin && stdenv.isx86_64)

Need to add `stdenv` somewhere after `lib` in the function args at the top.
