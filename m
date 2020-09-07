From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Mon, 07 Sep 2020 06:40:26 +0000
Message-ID: <89674.rc484211926@nixpkgs.nixlore.dev>
In-Reply-To: <89674.rc481163710@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.rc481163710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r484211926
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

not necessarily - it's been a while, but I believe it just keeps its own dependencies in its own tree and it builds them too. Adding an overlay seems like a lot of extra work.
