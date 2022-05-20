From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syft: mark x86_64-darwin broken
Date: Fri, 20 May 2022 20:59:17 +0000
Message-ID: <173770.rc878542237@nixpkgs.nixlore.dev>
In-Reply-To: <173770.patch.a168dedd87af@nixpkgs.nixlore.dev>
References: <173770@nixpkgs.nixlore.dev> <173770.patch.a168dedd87af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173770#discussion_r878542237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/syft/default.nix b/pkgs/tools/admin/syft/default.nix
> @@ -23,6 +23,8 @@ buildGoModule rec {
>    vendorSha256 = "sha256-nb7QcdmwAfYDTzCFNjs7uKwK/gng2iMD36ANaFSsftk=";
>  
>    nativeBuildInputs = [ installShellFiles ];
> +  buildInputs = lib.optionals (stdenv.isDarwin && stdenv.isx86_64)
> +    [ CoreFoundation ];

Missing in inputs.
