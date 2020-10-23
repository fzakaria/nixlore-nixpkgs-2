From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Fri, 23 Oct 2020 16:59:15 +0000
Message-ID: <90430.rc511017796@nixpkgs.nixlore.dev>
In-Reply-To: <90430.rc510530674@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.rc510530674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r511017796
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/newt/default.nix b/pkgs/development/libraries/newt/default.nix
> @@ -27,6 +36,13 @@ stdenv.mkDerivation rec {
>      "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
>    ];
>  
> +  outputs = [ "out" ] ++ lib.optional pythonSupport "python";

I would be for not having a separate input flag, and just always create a `python` output.

There's no conditional configure steps, and the python assets are always created as part of the build anyway.

I don't think it's worth having to do `newt.override { pythonSupport = true; }` to get the output which was "free" to begin with.
