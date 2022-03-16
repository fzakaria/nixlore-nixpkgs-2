From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: split off helper functions into systemd-lib
Date: Wed, 16 Mar 2022 17:41:03 +0000
Message-ID: <164317.rc828286568@nixpkgs.nixlore.dev>
In-Reply-To: <164317.rc828280647@nixpkgs.nixlore.dev>
References: <164317@nixpkgs.nixlore.dev> <164317.rc828280647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164317#discussion_r828286568
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -235,4 +236,205 @@ in rec {
>        ''}
>      ''; # */
>  
> +  makeJobScript = name: text:

It's only used in one module, so you could put it in a `let` binding there. (See the other comment about extracting to files)
