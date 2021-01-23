From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 14:47:59 +0000
Message-ID: <109393.rc563161052@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc563158510@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc563158510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563161052
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  buildPhase = " "; # we don't want the Makefile to be run
> +
> +  # this intentionally reproduces the same directory structure as it
> +  # is in the upstream repo, but only copies the files that are
> +  # needed.
> +  installPhase = ''
> +    mkdir -p $out/lib/systemd/system

oh, that's a bug i just introduced with one of the hasty edits.

the `bee-clef.service` fie needs to go there for the systemd machinery to pick it up, but i have accidentally deleted that `cp`.
