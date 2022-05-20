From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syft: mark x86_64-darwin broken
Date: Fri, 20 May 2022 16:08:59 +0000
Message-ID: <173770.rc878315545@nixpkgs.nixlore.dev>
In-Reply-To: <173770.rc878310949@nixpkgs.nixlore.dev>
References: <173770@nixpkgs.nixlore.dev> <173770.rc878310949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173770#discussion_r878315545
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/syft/default.nix b/pkgs/tools/admin/syft/default.nix
> @@ -23,6 +23,8 @@ buildGoModule rec {
>    vendorSha256 = "sha256-nb7QcdmwAfYDTzCFNjs7uKwK/gng2iMD36ANaFSsftk=";
>  
>    nativeBuildInputs = [ installShellFiles ];
> +  buildInputs = lib.optionals (stdenv.isDarwin && stdenv.isx86_64)

Yeah the whole thing doesnt work anyway. Waiting on

#101229

Ill just amend this PR to mark it broken on x86_64 darwin
