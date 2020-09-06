From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Sun, 06 Sep 2020 06:51:19 +0000
Message-ID: <89674.rc484030500@nixpkgs.nixlore.dev>
In-Reply-To: <89674.rc481163710@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.rc481163710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r484030500
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -76,6 +77,13 @@ _EOF
>  
>      patchShebangs scripts
>  
> +    # On Darwin, use the Nix-provided libxml2 instead of the patched version

Since Handbrake does a lot of package patching.
And since we can not impose those patches on the Nixpkgs, but they are expected in Handbrake.

It seems the solution is for Handbrake to have an overlay/override set for its dependencies. But that does not relate to this PR.
