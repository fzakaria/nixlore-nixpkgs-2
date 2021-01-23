From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 14:23:12 +0000
Message-ID: <109393.rc563158391@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563158391
X-GitHub-Login: sternenseemann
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

You don't need to distribute helper scripts for the nixos service in the package. Just use `writers.writeShellScript` in the service.
