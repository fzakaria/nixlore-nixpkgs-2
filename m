From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmseqs2: init at 14-7e284
Date: Sun, 30 Oct 2022 10:10:39 +0000
Message-ID: <198609.rc1008826067@nixpkgs.nixlore.dev>
In-Reply-To: <198609.patch.ed7511ad0229@nixpkgs.nixlore.dev>
References: <198609@nixpkgs.nixlore.dev> <198609.patch.ed7511ad0229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198609#discussion_r1008826067
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mmseqs2/default.nix b/pkgs/applications/science/biology/mmseqs2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, enableMpi ? (false && !stdenv.isDarwin)
> +, mpi
> +, openmp
> +, zlib
> +, bzip2
> +}:
> +
> +with lib;

That's pretty uncommon. Could we have just `lib.optional` where necessary? It's not a big distraction to write it out in full.
