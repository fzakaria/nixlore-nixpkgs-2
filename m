From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: configure repository and install git-lfs purely
Date: Fri, 23 Apr 2021 18:30:36 +0000
Message-ID: <120270.rc619421227@nixpkgs.nixlore.dev>
In-Reply-To: <120270.rc618945114@nixpkgs.nixlore.dev>
References: <120270@nixpkgs.nixlore.dev> <120270.rc618945114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120270#discussion_r619421227
X-GitHub-Login: kalbasit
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

hmm Good point. I should re-do the patch to offer a flag on `git lfs install` so it can be a controlled behavior. I'm going to also submit it upstream perhaps they would accept it and would relieve us from maintaining it.
