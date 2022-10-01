From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdsh: Fix building on aarch64-darwin
Date: Sat, 01 Oct 2022 16:07:32 +0000
Message-ID: <193232.rc985116490@nixpkgs.nixlore.dev>
In-Reply-To: <193232.patch.749fb432008e@nixpkgs.nixlore.dev>
References: <193232@nixpkgs.nixlore.dev> <193232.patch.749fb432008e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193232#discussion_r985116490
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pdsh/default.nix b/pkgs/tools/networking/pdsh/default.nix
> @@ -12,6 +12,13 @@ stdenv.mkDerivation rec {
>    buildInputs = [ perl readline ssh ]
>      ++ (lib.optional slurmSupport slurm);
>  
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  # Do not use git to derive a version.
> +  postPatch = ''
> +    sed -i 's/m4_esyscmd(\[git describe.*/[${version}])/' configure.ac

This postPatch hunk seems unrelated to the commit topic. Split into a new commit?
