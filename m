From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Mon, 17 Jan 2022 20:55:44 +0000
Message-ID: <147036.rc786285201@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc786267370@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc786267370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r786285201
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -991,6 +991,8 @@ with pkgs;
>  
>    amidst = callPackage ../tools/games/minecraft/amidst { };
>  
> +  bikeshed = python3Packages.callPackage ../applications/misc/bikeshed { };

Hmm, I was just following the other python-based targets, like `bashate` and friends.
Do you want me to add `python3Packages` to the top of this file and fix all occurrences of it used inside?
Wouldn't `callPackage` from `Python3Packages` conflict with the `callPackage` used for all other things here?
This seems like a problem that should be solved separately, once and for all, not as a part of this PR.
