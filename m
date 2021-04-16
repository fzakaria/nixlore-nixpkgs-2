From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unstable-updater.nix now understands a branch argument
Date: Fri, 16 Apr 2021 13:16:46 +0000
Message-ID: <119610.rc614829695@nixpkgs.nixlore.dev>
In-Reply-To: <119610.rc614814009@nixpkgs.nixlore.dev>
References: <119610@nixpkgs.nixlore.dev> <119610.rc614814009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119610#discussion_r614829695
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -8,6 +9,7 @@
>  # This is an updater for unstable packages that should always use the latest
>  # commit.
>  { url ? null # The git url, if empty it will be set to src.url
> +, branch ? null

Yes, but this is the git default. The intention is to simplify the code mostly, not to enforce some notion of a default branch. Setting the default value here means we always take the same code path.
