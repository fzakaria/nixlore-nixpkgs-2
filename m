From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 14:42:29 +0000
Message-ID: <109393.rc563160431@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc563158391@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc563158391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563160431
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,71 @@
> [...]
> +  # this intentionally reproduces the same directory structure as it
> +  # is in the upstream repo, but only copies the files that are
> +  # needed.
> +  installPhase = ''
> +    mkdir -p $out/lib/systemd/system
> +    cp packaging/clef-service $out
> +    #TODO delme substituteAll ${./ensure-clef-account} $out/ensure-clef-account
> +    cp ${./ensure-clef-account} $out/ensure-clef-account

well, it's an interesting situation here, because bee-clef is not a proper package. it's merely the files to run the `go-ethereum` package's `clef` executable as a service in a special configuration. the point of packaging up a `bee-clef` package form the upstream repo is to automatically inherit as much from them as possible.

would this new info justify the current setup for you?
