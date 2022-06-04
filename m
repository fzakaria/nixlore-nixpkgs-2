From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: use buildGoModule
Date: Sat, 04 Jun 2022 17:52:17 +0000
Message-ID: <176180.rc889599257@nixpkgs.nixlore.dev>
In-Reply-To: <176180.patch.0b0119f1ea0c@nixpkgs.nixlore.dev>
References: <176180@nixpkgs.nixlore.dev> <176180.patch.0b0119f1ea0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176180#discussion_r889599257
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
> @@ -1,43 +1,56 @@
> [...]
>    subPackages = [ "." ];
>  
>    preBuild = ''
> -    pushd go/src/github.com/git-lfs/git-lfs
> -      go generate ./commands
> -    popd
> +    go generate ./commands
>    '';

Please remove this `preBuild` step. IIUC is not necessary, it regenerates the .ronn documents, and it should be handled upstream.
