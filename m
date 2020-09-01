From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Tue, 01 Sep 2020 14:06:20 +0000
Message-ID: <89674.rc481163710@nixpkgs.nixlore.dev>
In-Reply-To: <89674.patch.bf0c0323ea64@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.patch.bf0c0323ea64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r481163710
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

these Darwin/Linux comments are confusing, neither line looks at the platform, so other platforms presumably get the Nix libxml2 as well?
