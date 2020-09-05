From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Sat, 05 Sep 2020 21:12:59 +0000
Message-ID: <89674.rc483990413@nixpkgs.nixlore.dev>
In-Reply-To: <89674.rc481163710@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.rc481163710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r483990413
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -76,6 +77,13 @@ _EOF
>  
>      patchShebangs scripts
>  
> +    # On Darwin, use the Nix-provided libxml2 instead of the patched version

Agreed, it's my fault, sorry. This was the first thing I did for nixpkgs and I split handbrake into the component packages because I thought it was cleaner. In reality many of those libraries are abandoned and applying the handbrake patches might not necessarily be a good idea.
