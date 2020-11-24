From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists.unique: Switch from recursive function to using a fold
Date: Tue, 24 Nov 2020 13:11:12 +0000
Message-ID: <104744.rc529533232@nixpkgs.nixlore.dev>
In-Reply-To: <104744.patch.85605c8a296b@nixpkgs.nixlore.dev>
References: <104744@nixpkgs.nixlore.dev> <104744.patch.85605c8a296b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104744#discussion_r529533232
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -643,10 +643,11 @@ rec {
>    unique = list:
>      if list == [] then
>        []

We can also remove this if condition now, because `foldl' f [] [] == []`
