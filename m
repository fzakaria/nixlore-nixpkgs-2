From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] lxqt: 0.16.0 -> 0.17.0
Date: Mon, 19 Apr 2021 16:16:34 +0000
Message-ID: <119577.rc615990460@nixpkgs.nixlore.dev>
In-Reply-To: <119577.rc614458536@nixpkgs.nixlore.dev>
References: <119577@nixpkgs.nixlore.dev> <119577.rc614458536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119577#discussion_r615990460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
> @@ -11,6 +11,7 @@
>  , lxqt-build-tools
>  , openbox
>  , lxqtUpdateScript
> +, perl
>  }:
>  
>  mkDerivation rec {

> If I try to add the cmake flag to the array in the setup hook (a bash script), I do not have access to ${perl}. If anybody knows how to do it, please tell me.

Maybe @perl@ and substituteAll but that would be almost equivalent to patching the cmake script.

> why would this be ideal?

Patching should be avoided if we can use some flag or option. If we can't than this is alright, too.

> What is the problem with propagating the dependence on perl?

I can't find the details right now but it should be avoided if there are easy ways around it.

Its not that important, I just thought we could easily use the flag for the usecase.
