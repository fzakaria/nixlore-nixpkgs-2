From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: configure repository and install git-lfs purely
Date: Fri, 23 Apr 2021 05:23:57 +0000
Message-ID: <120270.rc618945114@nixpkgs.nixlore.dev>
In-Reply-To: <120270.patch.13e3fb16a6bb@nixpkgs.nixlore.dev>
References: <120270@nixpkgs.nixlore.dev> <120270.patch.13e3fb16a6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120270#discussion_r618945114
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-lfs/default.nix b/pkgs/applications/version-management/git-lfs/default.nix
> @@ -11,6 +11,13 @@ buildGoPackage rec {
>      sha256 = "sha256-T4s/xnu5nL6dkEIo7xGywaE+EPH2OnzsaCF9OCGu7WQ=";
>    };
>  
> +  patches = [
> +    # patch git-lfs to install the git-lfs hook and configuration using the
> +    # absolute path to the git-lfs command. Doing so makes the git-lfs

Do those not path not be garbage collected at some point. This seems less optimal than the current state.
