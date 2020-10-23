From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Fri, 23 Oct 2020 00:23:02 +0000
Message-ID: <90430.rc510530674@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r510530674
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/newt/default.nix b/pkgs/development/libraries/newt/default.nix
> @@ -27,6 +36,13 @@ stdenv.mkDerivation rec {
>      "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
>    ];
>  
> +  outputs = [ "out" ] ++ lib.optional pythonSupport "python";

hmm is this the normal way to do optional python libraries? I've never seen it like this before. If this is an established pattern it's fine, but if it's your invention maybe make it something like `pythonLibrary`? an attribute called `python` seems to me like it should contain a python interpreter
