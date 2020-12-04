From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 19:30:41 +0000
Message-ID: <95226.c738974330@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738974330
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It works perfectly.
> 
> This is cleaned up from what worked for me just now. I'll update in a bit with the real hash when I've confirmed it works verbatim.
> 
> ```nix
> { pkgs, ... }:
> 
> let
>   rev = "a5c285a13d8a0d174a2bb397dededdc94b40f544";
> 
>   velorenAssets = pkgs.fetchFromGitLab {
>     owner = "veloren";
>     repo = "veloren";
>     inherit rev;
>     sha256 = "sha256-n1EqxxYDuDM9Cz10csf2EJoeOKaWCwXvkL7LX5IP+Yo=";
>   };
> 
>   velorenSrc = pkgs.fetchgit {
>     url = "https://gitlab.com/veloren/veloren";
>     branchName = "yusdacra/nix-assets";
>     inherit rev;
>     leaveDotGit = true;
>     sha256 = "sha256-moPhJ1+y5fuWtg/Osk+wO6gIErxEfbzRzFox0CTYW1Q=";
>   };
> 
>   system = "x86_64-linux";
> 
> in
>   import "${velorenSrc}/nix" {
>     inherit system;
>     assets = "${velorenAssets}/assets";
>   }
> ```
> 
> Edit: Hashed and confirmed.

That's nice! I'll try and see if I can get `git-lfs` to work properly. I decided to not merge the workaround branch, but I'll rebase it daily so don't worry :P
