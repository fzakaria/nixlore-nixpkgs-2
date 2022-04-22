From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchSourcetimePath(Bash|Csh|Fish|Posix): init; root: fix thisroot.* setxrd.*
Date: Fri, 22 Apr 2022 03:34:39 +0000
Message-ID: <169579.rc855740717@nixpkgs.nixlore.dev>
In-Reply-To: <169579.rc855409599@nixpkgs.nixlore.dev>
References: <169579@nixpkgs.nixlore.dev> <169579.rc855409599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169579#discussion_r855740717
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -38,15 +38,16 @@
>  , CoreSymbolication
>  , OpenGL
>  , noSplash ? false
> +, swVersPatch ? ./sw_vers.patch

The motivation is to make version (source) overriding easier.

I have a flake.nix in my analysis project that tracks the master branch of root-project/root. The ./sw_vers.patch is a moving target that needs to be regenerated from time to time.

I acknowledge that it's kinda "unusual". I would change it back if need be.
