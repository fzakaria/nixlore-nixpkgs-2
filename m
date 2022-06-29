From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Wed, 29 Jun 2022 08:55:59 +0000
Message-ID: <179522.rc909375771@nixpkgs.nixlore.dev>
In-Reply-To: <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r909375771
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -13,31 +17,39 @@ buildGo118Module rec {
> [...]
> -
> +    rev = "1cfe5f21ed3769f3248945cb886b73ed3f3f816d";
> +    sha256 = "kKLqapQbmwmuJ4Vfgjd9HjCVtFIdHpTORI4FSixJGaw=";
>      # We need the git revision
>      leaveDotGit = true;
> -    postFetch = ''
> -      git -C $out rev-parse HEAD > $out/.git-revision
> -      rm -rf $out/.git

not deleting .git afterwards is still a bad idea, https://github.com/NixOS/nixpkgs/issues/8567. please revert this.
