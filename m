From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Evolution etesync
Date: Mon, 25 Apr 2022 13:55:15 +0000
Message-ID: <130686.rc857655542@nixpkgs.nixlore.dev>
In-Reply-To: <130686.patch.7f4f37a0e2b4@nixpkgs.nixlore.dev>
References: <130686@nixpkgs.nixlore.dev> <130686.patch.7f4f37a0e2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130686#discussion_r857655542
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libetebase/default.nix b/pkgs/development/libraries/libetebase/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$out" ];
> +
> +  postInstall = ''
> +    # For references in evolution-etesync
> +    mkdir -p $out/include
> +    ln -s $out/include/etebase/etebase.h $out/include/etebase.h
> +    ln -s $out/lib/libetebase.so $out/lib/libetebase.so.0

This is upstream bug, they [set the soname](https://github.com/etesync/libetebase/blob/e06fe2461249b7e2f535fc485bf9a1abd67feff9/build.rs#L13) but not the symlink. Could you open a PR upstream to do that in the [Makefile](https://github.com/etesync/libetebase/blob/master/Makefile#L42)?
