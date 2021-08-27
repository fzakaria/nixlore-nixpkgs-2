From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.16.2 -> 0.17.0
Date: Fri, 27 Aug 2021 15:18:55 +0000
Message-ID: <135904.rc697524796@nixpkgs.nixlore.dev>
In-Reply-To: <135904.patch.c460e15a46bb@nixpkgs.nixlore.dev>
References: <135904@nixpkgs.nixlore.dev> <135904.patch.c460e15a46bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135904#discussion_r697524796
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -34,6 +34,10 @@ buildGoModule rec {
>      cp -r ${manifests} source/cmd/flux/manifests
>    '';
>  
> +  # Required to workaround test error:
> +  #   panic: mkdir /homeless-shelter: permission denied
> +  HOME=".";

Can we do `HOME=$TMPDIR`? That's the common fix for that issues
