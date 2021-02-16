From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: add targetPrefix to hardcoded references to CC=cc
Date: Tue, 16 Feb 2021 11:23:50 +0000
Message-ID: <113295.rc576749327@nixpkgs.nixlore.dev>
In-Reply-To: <113295@nixpkgs.nixlore.dev>
References: <113295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113295#discussion_r576749327
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
>    ];
>    makeFlags = [
>      "PREFIX=$(out)"
> -    "DEFAULT_CC=cc"
> +    "DEFAULT_CC=${stdenv.cc.targetPrefix}cc"

Need to revert
