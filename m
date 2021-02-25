From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfsutils: avoid hard links
Date: Thu, 25 Feb 2021 17:11:05 +0000
Message-ID: <114370.rc583012671@nixpkgs.nixlore.dev>
In-Reply-To: <114370.rc583004056@nixpkgs.nixlore.dev>
References: <114370@nixpkgs.nixlore.dev> <114370.rc583004056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114370#discussion_r583012671
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/jfsutils/default.nix b/pkgs/tools/filesystems/jfsutils/default.nix
> @@ -24,6 +24,14 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoreconfHook ];
>    buildInputs = [ libuuid ];
>  
> +  # Replace hard links with symlinks for reproducibility

I did consider this (https://github.com/NixOS/nixpkgs/issues/114331#issuecomment-786016848), but I wasn't sure there is a one-size-fits-all solution: a stdenv hook would have to decide whether to duplicate or symlink the files, and in the case of symlinks decide which is the "main" file that the others should link to.

Because of this I figured it might be better to fix this on a case-by-case basis. What do you think the default behavior should be?
