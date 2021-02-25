From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfsutils: avoid hard links
Date: Thu, 25 Feb 2021 20:25:59 +0000
Message-ID: <114370.rc583148750@nixpkgs.nixlore.dev>
In-Reply-To: <114370.rc583004056@nixpkgs.nixlore.dev>
References: <114370@nixpkgs.nixlore.dev> <114370.rc583004056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114370#discussion_r583148750
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/jfsutils/default.nix b/pkgs/tools/filesystems/jfsutils/default.nix
> @@ -24,6 +24,14 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ autoreconfHook ];
>    buildInputs = [ libuuid ];
>  
> +  # Replace hard links with symlinks for reproducibility

hm, perhaps fail packages if they have hardlinks then? That would be better than silent failure (or reproducibility).
